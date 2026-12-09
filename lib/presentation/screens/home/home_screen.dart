import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/providers/delivery_providers.dart';
import '../../../router/route_names.dart';
import '../../../services/location/location_service.dart';
import '../../controllers/delivery_controller.dart';
import '../../controllers/login_controller.dart';
import '../../styles/app_buttons.dart';
import '../../styles/app_colors.dart';
import '../../styles/app_text.dart';
import '../../widgets/delivery_card.dart';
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
      // Call the syncData method after the first frame is rendered
      ref.read(userLocationProvider.future).then((position) {
        print('User location: ${position.latitude}, ${position.longitude}');
      });

      // Push seed data to local storage
      try {
        ref.read(remoteDeliveryRepositoryProvider).pushDeliveries();
      } catch (e) {
        debugPrint(e.toString());
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push(RouteNames.map);
        },
        child: Icon(Icons.map),
      ),
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: Text('Delivery Tracker', style: AppTextStyles.h2),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              ref.read(loginControllerProvider.notifier).logout();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SynCard(),

            ListView.builder(
              itemBuilder: (context, index) {
                final deliveries = ref.watch(deliveryControllerProvider);
                return deliveries.when(
                  data: (data) {
                    if (data.isEmpty) {
                      return const Center(child: Text('No deliveries found'));
                    }
                    final delivery = data[index];
                    return DeliveryCard(delivery: delivery);
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) => const Center(child: Text('Error loading deliveries')),
                );
              },
              itemCount: ref.watch(deliveryControllerProvider).maybeWhen(data: (data) => data.length, orElse: () => 0),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
            ),
            SizedBox(height: 120),
          ],
        ),
      ),
    );
  }
}
