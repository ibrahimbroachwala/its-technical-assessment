import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../data/datasource/dummy_deliveries.dart';
import '../../../domain/providers/delivery_providers.dart';
import '../../../router/route_names.dart';
import '../../../services/location/location_service.dart';
import '../../../services/logging_service/logger.dart';
import '../../../utils/extensions.dart';
import '../../controllers/delivery_controller.dart';
import '../../controllers/login_controller.dart';
import '../../styles/app_buttons.dart';
import '../../styles/app_colors.dart';
import '../../styles/app_text.dart';
import 'widgets/delivery_card.dart';
import 'widgets/summary_card.dart';
import 'widgets/sync_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // ref.read(syncServiceProvider.notifier).syncData();

      // Push seed data to local storage
      try {
        // ref.read(remoteDeliveryRepositoryProvider).pushDeliveries(DELIVERIES);
        // ref.read(localDeliveryRepositoryProvider).pushDeliveries(DELIVERIES);
      } catch (e) {
        logDebug(e.toString());
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push(RouteNames.map);
        },
        backgroundColor: AppColors.primaryColor,
        label: Text('Open Map', style: AppTextStyles.p2.colored(AppColors.white)),
        icon: const Icon(Icons.map_rounded, color: AppColors.white),
      ),
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: Text('Delivery Tracker', style: AppTextStyles.h2),
        actionsPadding: const EdgeInsets.symmetric(horizontal: 8),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () {
              ref.read(loginControllerProvider.notifier).logout();
            },
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SynCard()),
          SliverToBoxAdapter(child: verticalSpace(16)),
          const SliverToBoxAdapter(child: SummaryCard()),
          SliverToBoxAdapter(child: verticalSpace(20)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text('Assigned', style: AppTextStyles.h3),
                        Text('Sorted by nearest location', style: AppTextStyles.label),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 120,
                    child: AppButton(
                      onPressed: () {
                        ref.read(deliveryControllerProvider.notifier).reSyncDeliveriesWithRemote();
                        ref.invalidate(userLocationProvider);
                      },
                      label: '📥 Refresh',
                      backgroundColor: AppColors.secondaryColor,
                      labelColor: AppColors.textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(child: verticalSpace(8)),
          SliverList.builder(
            itemCount: ref.watch(deliveryControllerProvider).maybeWhen(data: (data) => data.length, orElse: () => 0),
            itemBuilder: (context, index) {
              final userLocation = ref.watch(userLocationProvider);
              final deliveries = ref.watch(deliveriesSortedByDistanceProvider(userLocation.value));
              final delivery = deliveries[index];
              return DeliveryCard(delivery: delivery);
            },
          ),
          SliverToBoxAdapter(child: verticalSpace(120)),
        ],
      ),
    );
  }
}
