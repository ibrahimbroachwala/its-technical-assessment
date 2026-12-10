import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/delivery.dart';
import '../../domain/providers/delivery_providers.dart';
import '../../services/sync/sync_service.dart';

part 'delivery_controller.g.dart';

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

  Future<void> markDelivered(Delivery delivery) async {
    final localrepo = ref.read(localDeliveryRepositoryProvider);
    final syncRef = ref.read(syncServiceProvider.notifier);

    final updatedDelivery = delivery.copyWith(isSynced: false, deliveryStatus: DeliveryStatus.delivered);

    await localrepo.updateDelivery(updatedDelivery);
    
    //Sync parallelly
    unawaited(syncRef.syncData());
  
    unawaited(refreshDeliveries());
  }
}
