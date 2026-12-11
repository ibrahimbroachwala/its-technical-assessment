import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../domain/entities/delivery.dart';
import '../../../../utils/extensions.dart';
import '../../../controllers/delivery_controller.dart';
import '../../../styles/app_buttons.dart';
import '../../../styles/app_chip.dart';
import '../../../styles/app_colors.dart';
import '../../../styles/app_text.dart';
import 'failure_reason_sheet.dart';

Future<void> showDeliveryScanBottomSheet(BuildContext context, Delivery delivery) async {
  await showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(12))),
    useRootNavigator: true,
    showDragHandle: true,
    builder: (context) => DeliveryScanSheet(delivery: delivery),
  );
}

class DeliveryScanSheet extends ConsumerWidget {
  const DeliveryScanSheet({required this.delivery, super.key});

  final Delivery delivery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: .start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(child: Text(delivery.name.substring(0, 1))),
              horizontalSpace(8),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(delivery.name, style: AppTextStyles.p3),

                    Text('ITS ${delivery.hofIts}', style: AppTextStyles.p6),
                  ],
                ),
              ),
              AppChip(
                label: delivery.deliveryStatus.name.toUpperCase(),
                backgroundColor: delivery.deliveryStatus.color,
              ),
            ],
          ),
          verticalSpace(12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text('📍 ${delivery.address}', style: AppTextStyles.p4),
                    verticalSpace(4),
                    Text('📞 ${delivery.contact}', style: AppTextStyles.p4),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                child: AppButton(
                  onPressed: () {
                    final uri = Uri(scheme: 'tel', path: delivery.contact);
                    launchUrl(uri);
                  },
                  label: '📞 Call',
                  backgroundColor: AppColors.backgroundColor,
                  labelColor: AppColors.textColor,
                ),
              ),
            ],
          ),

          verticalSpace(16),
          SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Flexible(
                  child: AppButton(
                    backgroundColor: AppColors.secondaryColor,
                    labelColor: AppColors.textColor,
                    onPressed: () {
                      showFailureReasonSelectBottomSheet(context, (reason) {
                        ref.read(deliveryControllerProvider.notifier).markFailedDelivery(delivery, reason);
                        context
                          ..pop()
                          ..pop()
                          ..pop();
                      });
                    },
                    icon: const Icon(Icons.clear, color: AppColors.primaryColor),
                    label: 'Failed to Deliver',
                  ),
                ),
                horizontalSpace(8),
                Flexible(
                  child: AppButton(
                    isDisabled: delivery.deliveryStatus == DeliveryStatus.delivered,
                    onPressed: () {
                      ref.read(deliveryControllerProvider.notifier).markDelivered(delivery);
                      context
                        ..pop()
                        ..pop();
                    },
                    icon: const Icon(Icons.check_rounded, color: AppColors.backgroundColor),
                    label: 'Mark Delivered',
                  ),
                ),
              ],
            ),
          ),
          verticalSpace(12),
        ],
      ),
    );
  }
}
