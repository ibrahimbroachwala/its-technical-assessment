import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../providers/theme_provider.dart';
import '../../../services/location/location_service.dart';
import '../../controllers/delivery_controller.dart';
import '../../styles/app_text.dart';
import '../home/widgets/delivery_card.dart';
import '../home/widgets/summary_card.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  MapController? mapController;
  PageController? pageController;

  @override
  void initState() {
    super.initState();
    mapController = MapController();
    pageController = PageController(viewportFraction: 0.90);
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(themeProvider);
    final deliveries = ref.watch(deliveryControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Map View', style: AppTextStyles.h3),
        centerTitle: true,
        leading: IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.chevron_left)),
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: mapController,
            options: const MapOptions(initialCenter: LatLng(19.2213937, 73.1123818), initialZoom: 15),
            children: [
              TileLayer(
                // Bring your own tiles
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', // For demonstration only
                userAgentPackageName: 'in.tappstudio.deliverytracker',
                // And many more recommended properties!
              ),
              MarkerLayer(
                markers: [
                  ...deliveries.value?.map((e) {
                        return Marker(
                          point: LatLng(e.position.latitude, e.position.longitude),
                          width: 20,
                          height: 20,
                          child: const Icon(Icons.location_history_rounded),
                        );
                      }) ??
                      [],
                ],
              ),
            ],
          ),
          const Padding(padding: EdgeInsets.symmetric(vertical: 16), child: SummaryCard()),
          Positioned(
            bottom: 0,
            child: SizedBox(
              width: MediaQuery.sizeOf(context).width,
              height: 208,
              child: PageView.builder(
                controller: pageController,
                allowImplicitScrolling: true,
                onPageChanged: (value) {
                  final userLocation = ref.watch(userLocationProvider);
                  final deliveries = ref.watch(sortedDeliveriesByDistanceProvider(userLocation.value));
                  final delivery = deliveries[value];
                  mapController?.move(LatLng(delivery.position.latitude, delivery.position.longitude), 17);
                },
                padEnds: false,
                itemCount: ref
                    .watch(deliveryControllerProvider)
                    .maybeWhen(data: (data) => data.length, orElse: () => 0),
                itemBuilder: (context, index) {
                  final userLocation = ref.watch(userLocationProvider);
                  final deliveries = ref.watch(sortedDeliveriesByDistanceProvider(userLocation.value));
                  final delivery = deliveries[index];
                  return DeliveryCard(delivery: delivery);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
