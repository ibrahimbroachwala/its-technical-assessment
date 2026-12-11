import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../domain/entities/delivery.dart';
import '../../../../router/route_names.dart';
import '../../../../services/location/location_service.dart';
import '../../../../services/logging_service/logger.dart';
import '../../../../utils/extensions.dart';
import '../../../styles/app_buttons.dart';
import '../../../styles/app_chip.dart';
import '../../../styles/app_colors.dart';
import '../../../styles/app_text.dart';
import 'delivery_details.dart';

class DeliveryCard extends ConsumerWidget {
  const DeliveryCard({required this.delivery, this.isAdminCard = false, super.key});

  final Delivery delivery;
  final bool isAdminCard;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    logDebug('building deliverycard #${delivery.hofIts}');
    return InkWell(
      onTap: () {
        showDeliveryDetailsBottomSheet(context, delivery);
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Padding(
          padding: const EdgeInsets.all(16),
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
                        Text(delivery.name, style: AppTextStyles.p2),

                        Text('ITS ${delivery.hofIts}', style: AppTextStyles.p5),
                      ],
                    ),
                  ),
                  AppChip(
                    label: delivery.deliveryStatus.name.toUpperCase(),
                    backgroundColor: delivery.deliveryStatus.color,
                  ),
                ],
              ),
              verticalSpace(8),
              Text('📍 ${delivery.address}', style: AppTextStyles.p4),
              Consumer(
                builder: (context, ref, _) {
                  final userLocation = ref.watch(userLocationProvider);
                  final userLatLong = LatLong(
                    latitude: userLocation.value?.latitude ?? 0,
                    longitude: userLocation.value?.longitude ?? 0,
                  );
                  final deliveryLatLong = LatLong(
                    latitude: delivery.position.latitude,
                    longitude: delivery.position.longitude,
                  );

                  final showDistance = userLocation.value != null;
                  final distance = distanceBetween(userLatLong, deliveryLatLong);

                  return Text(
                    !showDistance ? '➤ Fetching location...' : ' ➤ ${(distance / 1000).toStringAsFixed(2)}km away',
                    style: AppTextStyles.p4,
                  );
                },
              ),
              if (delivery.lastDeliveryAttempt?.failureReason != null) ...[
                Text('📄 ${delivery.lastDeliveryAttempt?.failureReason}', style: AppTextStyles.p4.bold),
                verticalSpace(8),
              ],
              verticalSpace(16),
              if (isAdminCard && delivery.lastDeliveryAttempt?.createdAt != null) ...[
                Text(
                  '🕓 Attempted at: ${DateFormat('h:mm a MMM d, yy').format(delivery.lastDeliveryAttempt!.createdAt)}',
                  style: AppTextStyles.p4,
                ),
                verticalSpace(16),
              ],
              if (!isAdminCard)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Flexible(
                      child: AppButton(
                        backgroundColor: AppColors.secondaryColor,
                        labelColor: AppColors.textColor,
                        onPressed: () {
                          launchMap(delivery.position);
                        },
                        label: '➤  Navigate',
                      ),
                    ),
                    horizontalSpace(8),
                    Flexible(
                      child: AppButton(
                        isDisabled: delivery.deliveryStatus == DeliveryStatus.delivered,
                        onPressed: () {
                          context.push(RouteNames.qr);
                        },
                        label: '⛶  Scan QR',
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
