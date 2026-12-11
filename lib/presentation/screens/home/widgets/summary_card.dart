import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/entities/delivery.dart';
import '../../../../providers/theme_provider.dart';
import '../../../../utils/extensions.dart';
import '../../../controllers/delivery_controller.dart';
import '../../../styles/app_colors.dart';
import '../../../styles/app_text.dart';

class SummaryCard extends ConsumerWidget {
  const SummaryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(themeProvider);

    var assigned = 0;
    var delivered = 0;
    var failed = 0;
    ref.watch(deliveryControllerProvider).whenData((value) {
      assigned = value.length;
      delivered = value.where((element) => element.deliveryStatus == DeliveryStatus.delivered).length;
      failed = value.where((element) => element.deliveryStatus == DeliveryStatus.failed).length;
    });

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),

      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: .start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Today's Summary", style: AppTextStyles.h3),
            verticalSpace(12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.black12),
                    child: SizedBox(
                      height: 64,
                      child: Column(
                        mainAxisAlignment: .center,
                        children: [
                          Text('$assigned', style: AppTextStyles.h1),
                          verticalSpace(4),
                          Text('Assigned', style: AppTextStyles.label),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.black12),
                    child: SizedBox(
                      height: 64,
                      child: Column(
                        mainAxisAlignment: .center,
                        children: [
                          Text('$delivered', style: AppTextStyles.h1),
                          verticalSpace(4),
                          Text('Delivered', style: AppTextStyles.label),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.black12),
                    child: SizedBox(
                      height: 64,
                      child: Column(
                        mainAxisAlignment: .center,
                        children: [
                          Text('$failed', style: AppTextStyles.h1),
                          verticalSpace(4),
                          Text('Failed', style: AppTextStyles.label),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
