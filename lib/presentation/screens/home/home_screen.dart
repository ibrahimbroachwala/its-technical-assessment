import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../data/datasource/dummy_deliveries.dart';
import '../../../domain/entities/delivery.dart';
import '../../../providers/delivery_providers.dart';
import '../../../providers/theme_provider.dart';
import '../../../router/route_names.dart';
import '../../../services/location/location_service.dart';
import '../../../services/logging_service/logger.dart';
import '../../../services/notification/notification_service.dart';
import '../../../utils/extensions.dart';
import '../../controllers/delivery_controller.dart';
import '../../controllers/login_controller.dart';
import '../../styles/app_buttons.dart';
import '../../styles/app_colors.dart';
import '../../styles/app_text.dart';
import '../search_controller.dart';
import 'widgets/delivery_card.dart';
import 'widgets/search_and_filter_bar.dart';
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
      ref.read(fCMNotificationProvider.notifier).requestPermission();

      // Push seed data to local & remote storage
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
    ref.watch(themeProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push(RouteNames.map);
        },
        backgroundColor: AppColors.primaryColor,
        label: Text('Open Map', style: AppTextStyles.p2.colored(AppColors.white)),
        icon: const Icon(Icons.map_rounded, color: AppColors.white),
      ),
      appBar: AppBar(
        title: Text('Delivery Tracker', style: AppTextStyles.h2),
        actionsPadding: const EdgeInsets.symmetric(horizontal: 8),
        actions: [
          PopupMenuButton<int>(
            itemBuilder: (context) => [
              // PopupMenuItem 1
              PopupMenuItem(
                onTap: () {
                  ref.read(themeProvider.notifier).toggleTheme();
                },
                // row
                child: Row(
                  children: [
                    Icon(ref.watch(themeProvider).isDark ? Icons.light_mode : Icons.dark_mode),
                    horizontalSpace(8),
                    Text("Toggle Theme", style: AppTextStyles.p4),
                  ],
                ),
              ),

              PopupMenuItem(
                onTap: () {
                  ref.read(loginControllerProvider.notifier).logout();
                },
                // row with two children
                child: Row(
                  children: [
                    const Icon(Icons.logout_rounded),
                    horizontalSpace(8),
                    Text("Logout", style: AppTextStyles.p4),
                  ],
                ),
              ),
            ],
            offset: const Offset(0, 100),
            elevation: 2,
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: verticalSpace(16)),
          const SliverToBoxAdapter(child: SynCard()),
          SliverToBoxAdapter(child: verticalSpace(16)),
          const SliverToBoxAdapter(child: SummaryCard()),
          SliverToBoxAdapter(child: verticalSpace(20)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                crossAxisAlignment: .end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(start: 8),
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Consumer(
                            builder: (context, ref, child) {
                              final appliedfilter = ref.watch(filterControllerProvider);

                              final title = switch (appliedfilter) {
                                DeliveryStatus.delivered => 'Deliveries Completed',
                                DeliveryStatus.failed => 'Deliveries Failed',
                                DeliveryStatus.pending => 'Deliveries Pending',

                                null => 'Deliveries Assigned',
                              };

                              return Text(title, style: AppTextStyles.h3);
                            },
                          ),
                          Text('Sorted by nearest location', style: AppTextStyles.label),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 120,
                    child: AppButton(
                      onPressed: () {
                        ref.read(deliveryControllerProvider.notifier).downloadDeliveriesFromRemote();
                        ref.invalidate(userLocationProvider);
                      },
                      icon: const Icon(Icons.refresh_rounded, color: AppColors.textColor),
                      label: 'Refresh',
                      backgroundColor: AppColors.secondaryColor,
                      labelColor: AppColors.textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(child: verticalSpace(20)),
          const SliverToBoxAdapter(child: SearchAndFilterBar()),
          SliverToBoxAdapter(child: verticalSpace(8)),
          SliverList.builder(
            itemCount: ref.watch(filteredDeliveriesProvider).length,
            itemBuilder: (context, index) {
              final deliveries = ref.watch(filteredDeliveriesProvider);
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
