import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/sync_status.dart';
import '../../domain/providers/delivery_providers.dart';
import '../connectivity/connectivity_service.dart';

part 'sync_service.g.dart';

@Riverpod(keepAlive: true)
Future<int> unsyncedCount(Ref ref) async {
  final localData = await ref.watch(localDeliveryRepositoryProvider).getDeliveries();
  return localData.where((element) => !element.isSynced).toList().length;
}

@Riverpod(keepAlive: true)
class SyncService extends _$SyncService {
  @override
  FutureOr<SyncStatus> build() {
    setupSyncListener();
    return SyncStatus.synced;
  }

  Future<void> syncData() async {
    debugPrint('syncdata called');
    final localDataRef = ref.read(localDeliveryRepositoryProvider);
    final remoteDatRef = ref.read(remoteDeliveryRepositoryProvider);

    state = const AsyncValue.loading();

    final localData = await ref.watch(localDeliveryRepositoryProvider).getDeliveries();

    state = await AsyncValue.guard(() async {
      for (final delivery in localData) {
        if (!delivery.isSynced) {
          debugPrint('Found unsynced delivery');
          //update remote ref with new delivery status
          await remoteDatRef.updateDelivery(delivery);

          //Udpate local copy with isSynced = true
          await localDataRef.updateDelivery(delivery.copyWith(isSynced: true));
        }
      }
      return SyncStatus.synced;
    });
  }

  void setupSyncListener() {
    ref.watch(isOnlineProvider).whenData((value) {
      syncData();
    });

    ref.watch(unsyncedCountProvider).whenData((value) {
      if (value > 0) {
        state = const AsyncData(SyncStatus.pending);
      }
    });
  }
}
