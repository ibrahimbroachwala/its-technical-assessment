import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/entities/sync_status.dart';
import '../../../../services/connectivity/connectivity_service.dart';
import '../../../../services/sync/sync_service.dart';
import '../../../../utils/extensions.dart';
import '../../../styles/app_colors.dart';
import '../../../styles/app_text.dart';

class SynCard extends ConsumerWidget {
  const SynCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final syncservice = ref.watch(syncServiceProvider);

    var isOnline = false;
    ref.watch(isOnlineProvider).whenData((value) {
      isOnline = value;
    });

    return Container(
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: AppColors.white),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Sync Status', style: AppTextStyles.h3),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isOnline ? Colors.green.withAlpha(100) : Colors.grey.withAlpha(100),
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        decoration: BoxDecoration(shape: BoxShape.circle, color: isOnline ? Colors.green : Colors.grey),
                        height: 8,
                        width: 8,
                      ),
                      horizontalSpace(4),
                      Text(isOnline ? 'Online' : 'Offline'),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: syncservice.when(
                data: (data) {
                  if (data == SyncStatus.synced) {
                    return Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.green, size: 16),
                        horizontalSpace(4),
                        Text('Everything is synced', style: AppTextStyles.label),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                },
                loading: () => Text('Sync in progress', style: AppTextStyles.label),
                error: (error, stackTrace) => Text('Sync failed', style: AppTextStyles.label),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
