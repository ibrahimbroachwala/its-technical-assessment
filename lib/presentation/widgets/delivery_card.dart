import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/delivery.dart';
import '../../domain/providers/delivery_providers.dart';
import '../../utils/extensions.dart';
import '../controllers/delivery_controller.dart';
import '../styles/app_buttons.dart';
import '../styles/app_text.dart';

class DeliveryCard extends ConsumerWidget {
  const DeliveryCard({super.key, required this.delivery});

  final Delivery delivery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.white),
      child: Column(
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
              Chip(
                padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 2.0),
                label: Text(delivery.deliveryStatus.name.toUpperCase(), style: AppTextStyles.p6.fontS(10).bold),
                backgroundColor: delivery.deliveryStatus.color,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.0)),
              ),
            ],
          ),
          Text(delivery.address, style: AppTextStyles.p4),
          verticalSpace(8),
          AppButton(
            onPressed: () {
              ref.read(deliveryControllerProvider.notifier).markDelivered(delivery);
            },
            label: 'Scan Qr',
          ),
        ],
      ),
    );
  }
}
