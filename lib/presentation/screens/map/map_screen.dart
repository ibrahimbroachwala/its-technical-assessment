import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../domain/entities/delivery.dart';
import '../../controllers/delivery_controller.dart';
import '../../styles/app_text.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  List<Delivery> deliveries = [];
  MapController? mapController;

  @override
  void initState() {
    super.initState();
    mapController = MapController();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(deliveryControllerProvider).whenData((value) {
      deliveries = value;
    });
    return Scaffold(
      appBar: AppBar(
        title: Text('Map View', style: AppTextStyles.h3),
        centerTitle: true,
        leading: IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.chevron_left)),
      ),
      body: FlutterMap(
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
              ...deliveries.map((e) {
                return Marker(
                  point: LatLng(e.position.latitude, e.position.longitude),
                  width: 20,
                  height: 20,
                  child: const Icon(Icons.location_history_rounded),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
