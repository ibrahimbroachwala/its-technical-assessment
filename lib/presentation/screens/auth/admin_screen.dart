import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/datasource/dummy_deliveries.dart';
import '../../../domain/entities/delivery.dart';
import '../../../providers/auth_providers.dart';
import '../../../providers/delivery_providers.dart';
import '../../../services/location/location_service.dart';
import '../../../utils/extensions.dart';
import '../../controllers/delivery_controller.dart';
import '../../styles/app_buttons.dart';
import '../../styles/app_text.dart';
import '../home/widgets/delivery_card.dart';
import '../home/widgets/search_and_filter_bar.dart';
import '../home/widgets/summary_card.dart';

class AdminScreen extends ConsumerStatefulWidget {
  const AdminScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdminScreenState();
}

class _AdminScreenState extends ConsumerState<AdminScreen> {
  LatLong? currentLocation;

  Future<List<Delivery>> _generateDeliveries() async {
    currentLocation = await ref.watch(userLocationProvider.future);

    if (currentLocation == null) return [];

    final random = Random();

    final updatedDeliveries1 = DELIVERIES.slice(0, 10).map((delivery) {
      final addlat = (-0.5 + random.nextDouble()) * 0.001;
      final addlong = (-0.5 + random.nextDouble()) * 0.001;

      return delivery.copyWith(
        position: LatLong(
          latitude: currentLocation!.latitude + addlat,
          longitude: currentLocation!.longitude - addlong,
        ),
      );
    }).toList();

    final updatedDeliveries2 = DELIVERIES.slice(11, 19).map((delivery) {
      final addlat = (-0.5 + random.nextDouble()) * 0.05;
      final addlong = (-0.5 + random.nextDouble()) * 0.05;

      return delivery.copyWith(
        position: LatLong(
          latitude: currentLocation!.latitude + addlat,
          longitude: currentLocation!.longitude - addlong,
        ),
      );
    }).toList();

    return [...updatedDeliveries1, ...updatedDeliveries2];
  }

  void _refresh() {
    ref.read(deliveryControllerProvider.notifier).downloadDeliveriesFromRemote();
    ref.invalidate(userLocationProvider);
  }

  @override
  Widget build(BuildContext context) {
    currentLocation = ref.watch(userLocationProvider).value;
    return Scaffold(
      appBar: AppBar(
        title: Text('Delivery Tracker Admin', style: AppTextStyles.h3),
        actions: [
          IconButton(onPressed: _refresh, icon: const Icon(Icons.refresh_rounded)),
          IconButton(
            onPressed: () {
              ref.read(authRepositoryProvider).logout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text('Current Location', style: AppTextStyles.h3),
                          Text(
                            'Lat: ${currentLocation?.latitude.toStringAsFixed(4)} Long: ${currentLocation?.longitude.toStringAsFixed(4)}',
                          ),
                        ],
                      ),
                    ),
                    Text('Deliveries assigned to Staff1', style: AppTextStyles.h3),
                    verticalSpace(16),
                    const SummaryCard(),
                    verticalSpace(16),
                    const SearchAndFilterBar(),
                    verticalSpace(16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: ref.watch(filteredDeliveriesProvider).length,
                      itemBuilder: (context, index) {
                        final deliveries = ref.watch(filteredDeliveriesProvider);
                        final delivery = deliveries[index];
                        return IgnorePointer(child: DeliveryCard(delivery: delivery, isAdminCard: true));
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  const Text(
                    'This will generate delvieries from less than 100mtrs upto 5 km from your location. It will reset attempts and status of all deliveries in Firestore.',
                    textAlign: TextAlign.center,
                  ),
                  verticalSpace(16),
                  AppButton(
                    label: 'Generate Deliveries',
                    onPressed: () async {
                      await ref.read(remoteDeliveryRepositoryProvider).pushDeliveries(await _generateDeliveries());
                      _refresh();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
