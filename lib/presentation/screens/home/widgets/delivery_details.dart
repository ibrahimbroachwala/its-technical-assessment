import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../domain/entities/delivery.dart';
import '../../../../router/route_names.dart';
import '../../../../services/location/location_service.dart';
import '../../../../utils/extensions.dart';
import '../../../controllers/delivery_controller.dart';
import '../../../styles/app_buttons.dart';
import '../../../styles/app_colors.dart';
import '../../../styles/app_text.dart';

Future<void> showDeliveryDetailsBottomSheet(BuildContext context, Delivery delivery) {
  return showModalBottomSheet(
    constraints: BoxConstraints(minHeight: MediaQuery.sizeOf(context).height * 0.7),
    context: context,
    backgroundColor: AppColors.white,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(12))),
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (BuildContext context) => Container(
      height: MediaQuery.of(context).size.height * 0.65,
      child: DeliveryDetailsSheet(delivery: delivery),
    ),
  );
}

class DeliveryDetailsSheet extends ConsumerWidget {
  const DeliveryDetailsSheet({super.key, required this.delivery});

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
              Chip(
                padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 2.0),
                label: Text(delivery.deliveryStatus.name.toUpperCase(), style: AppTextStyles.p6.fontS(10).bold),
                backgroundColor: delivery.deliveryStatus.color,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32.0)),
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
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: FlutterMap(
                options: MapOptions(
                  initialCenter: LatLng(delivery.position.latitude, delivery.position.longitude),
                  initialZoom: 17,
                ),
                children: [
                  TileLayer(
                    // Bring your own tiles
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', // For demonstration only
                    userAgentPackageName: 'in.tappstudio.deliverytracker',
                    // And many more recommended properties!
                  ),
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: LatLng(delivery.position.latitude, delivery.position.longitude),
                        width: 20,
                        height: 20,
                        child: const Icon(Icons.location_history_rounded),
                      ),
                    ],
                  ),
                ],
              ),
            ),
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
          ),
          verticalSpace(12),
        ],
      ),
    );
  }
}
