import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/sync_status.dart';
import '../../providers/delivery_providers.dart';
import '../connectivity/connectivity_service.dart';
import '../logging_service/logger.dart';

part 'sync_service.g.dart';

@Riverpod(keepAlive: true)
class SyncService extends _$SyncService {
  @override
  FutureOr<SyncStatus> build() {
    setupSyncListener();
    return SyncStatus.synced;
  }

  Future<void> syncData() async {
    if (state.isLoading) return;
    if (!(ref.watch(isOnlineProvider).value ?? false)) {
      state = const AsyncData(SyncStatus.pending);
      return;
    }

    logDebug('syncData called');

    final localDataRef = ref.read(localDeliveryRepositoryProvider);
    final remoteDatRef = ref.read(remoteDeliveryRepositoryProvider);

    state = const AsyncValue.loading();

    final localData = await localDataRef.getDeliveries();

    try {
      for (final delivery in localData) {
        if (!delivery.isSynced) {
          logDebug('unsynced delivery ${delivery.hofIts}');
          await remoteDatRef.updateDelivery(delivery);
          logDebug('updated remote ${delivery.hofIts}');
          await localDataRef.updateDelivery(delivery.copyWith(isSynced: true));
          logDebug('udpated local ${delivery.hofIts}');
        }
      }
      state = const AsyncData(SyncStatus.synced);
    } catch (e, s) {
      state = AsyncError(e, s);
    }

    logDebug('Sync result: $state');
  }

  void setupSyncListener() {
    ref.listen(isOnlineProvider, (previous, next) {
      if (next.value ?? false) syncData();
    });
  }
}
