import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/delivery.dart';
import '../../domain/entities/delivery_attempt.dart';
import '../../domain/providers/delivery_providers.dart';
import '../../services/location/location_service.dart';
import '../../services/logging_service/logger.dart';
import '../../services/sync/sync_service.dart';
import '../../utils/constants.dart';
import '../styles/app_toast.dart';

part 'delivery_controller.g.dart';

@riverpod
List<Delivery> deliveriesSortedByDistance(Ref ref, LatLong? userLocation) {
  final deliveries = ref.watch(deliveryControllerProvider);
  if (userLocation == null) {
    return deliveries.value ?? [];
  }

  final sortedList = deliveries.value;
  sortedList?.sort((a, b) {
    final userLatLong = LatLong(latitude: userLocation.latitude, longitude: userLocation.longitude);
    final deliveryALatLong = LatLong(latitude: a.position.latitude, longitude: a.position.longitude);
    final deliveryBLatLong = LatLong(latitude: b.position.latitude, longitude: b.position.longitude);

    return distanceBetween(userLatLong, deliveryALatLong).compareTo(distanceBetween(userLatLong, deliveryBLatLong));
  });

  return sortedList ?? [];
}

@Riverpod(keepAlive: true)
class DeliveryController extends _$DeliveryController {
  @override
  FutureOr<List<Delivery>> build() {
    return ref.watch(localDeliveryRepositoryProvider).getDeliveries();
  }

  Future<void> refreshDeliveries() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => ref.watch(localDeliveryRepositoryProvider).getDeliveries());
  }

  Future<void> reSyncDeliveriesWithRemote() async {
    try {
      final remoteRef = ref.read(remoteDeliveryRepositoryProvider);
      final localRef = ref.read(localDeliveryRepositoryProvider);

      final deliveries = await remoteRef.getDeliveries();
      await localRef.pushDeliveries(deliveries);
      AppToast.showSuccessToast(title: 'Download Succesfull', description: 'Fetched assigned deliveries from server');

      unawaited(refreshDeliveries());
    } catch (e) {
      AppToast.showErrorToast(title: 'Failed to download', description: 'Please check internet connection');
      logDebug(e.toString());
    }
  }

  Future<void> markDelivered(Delivery delivery) async {
    try {
      final localrepo = ref.read(localDeliveryRepositoryProvider);
      final syncRef = ref.read(syncServiceProvider.notifier);
      final userlocation = ref.watch(userLocationProvider).value;

      if (!isGeoFenceValid(userlocation, delivery)) {
        return;
      }

      final deliveryAttempt = DeliveryAttempt(
        deliveryStatus: DeliveryStatus.delivered,
        //local time since conflict can only happen when scanning QRs in one region (No need to use UTC)
        createdAt: DateTime.now(),
        attemptedBy: FirebaseAuth.instance.currentUser?.email,
        location: userlocation,
      );

      final updatedDelivery = delivery.copyWith(
        isSynced: false,
        deliveryStatus: DeliveryStatus.delivered,
        lastDeliveryAttempt: deliveryAttempt,
      );

      await localrepo.updateDelivery(updatedDelivery);

      AppToast.showSuccessToast(title: 'Delivered Succesfully', description: 'ITS ${updatedDelivery.hofIts}');

      //Sync parallelly
      unawaited(syncRef.syncData());
      unawaited(refreshDeliveries());
    } catch (e) {
      logDebug(e.toString());
    }
  }

  Future<void> markFailedDelivery(Delivery delivery, String failureReason) async {
    try {
      final localrepo = ref.read(localDeliveryRepositoryProvider);
      final syncRef = ref.read(syncServiceProvider.notifier);
      final userlocation = ref.watch(userLocationProvider).value;

      if (!isGeoFenceValid(userlocation, delivery)) {
        return;
      }

      final deliveryAttempt = DeliveryAttempt(
        deliveryStatus: DeliveryStatus.failed,
        //local time since conflict can only happen when scanning QRs in one region (No need to use UTC)
        createdAt: DateTime.now(),
        attemptedBy: FirebaseAuth.instance.currentUser?.email,
        failureReason: failureReason,
        location: userlocation,
      );

      final updatedDelivery = delivery.copyWith(
        isSynced: false,
        deliveryStatus: DeliveryStatus.failed,
        lastDeliveryAttempt: deliveryAttempt,
      );

      await localrepo.updateDelivery(updatedDelivery);

      AppToast.showSuccessToast(title: 'Marked Delivery Failed', description: 'ITS ${updatedDelivery.hofIts}');

      //Sync parallelly
      unawaited(syncRef.syncData());
      unawaited(refreshDeliveries());
    } catch (e) {
      logDebug(e.toString());
    }
  }

  bool isGeoFenceValid(LatLong? userlocation, Delivery delivery) {
    //GeoFencing
    if (AppConstants.GEOFENCING_ENABLED) {
      if (userlocation != null && distanceBetween(userlocation, delivery.position) > 100) {
        AppToast.showErrorToast(
          title: 'Too Far',
          description: 'Please scan within 100 metres of the delivery location',
        );
        return false;
      }
    }
    return true;
  }
}
