import 'dart:io';
import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../domain/entities/delivery.dart';

part 'location_service.g.dart';

// current location
// 19.2213937, 73.1123818

@riverpod
FutureOr<LatLong> userLocation(Ref ref) async {
  final hasPermission = await checkLocationPermissions();

  if (hasPermission == false) {
    throw Future.error('Location permissions are denied');
  }

  const locationSettings = LocationSettings(accuracy: LocationAccuracy.high, distanceFilter: 100);

  // When we reach here, permissions are granted and we can
  // continue accessing the position of the device.
  final position = await Geolocator.getCurrentPosition(locationSettings: locationSettings);

  return LatLong(latitude: position.latitude, longitude: position.longitude);
}

//Geofencing
double distanceBetween(LatLong position1, LatLong position2) {
  final distanceInMeters = Geolocator.distanceBetween(
    position1.latitude,
    position1.longitude,
    position2.latitude,
    position2.longitude,
  );

  return distanceInMeters;
}

//Geofencing
bool isWithin100Meters(Position position1, Position position2) {
  final distanceInMeters = Geolocator.distanceBetween(
    position1.latitude,
    position1.longitude,
    position2.latitude,
    position2.longitude,
  );

  return distanceInMeters <= 100;
}

Future<bool> checkLocationPermissions() async {
  bool serviceEnabled;
  LocationPermission permission;

  // Test if location services are enabled.
  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    // Location services are not enabled don't continue
    // accessing the position and request users of the
    // App to enable the location services.
    return false;
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      // Permissions are denied, next time you could try
      // requesting permissions again (this is also where
      // Android's shouldShowRequestPermissionRationale
      // returned true. According to Android guidelines
      // your App should show an explanatory UI now.
      return false;
    }
  }

  if (permission == LocationPermission.deniedForever) {
    // Permissions are denied forever, handle appropriately.
    return false;
  }

  return true;
}

// Source - https://stackoverflow.com/a/76783286
// Posted by Carl Smith
// Retrieved 2026-12-10, License - CC BY-SA 4.0
Future<void> launchMap(LatLong location) async {
  String appleUrl =
      'https://maps.apple.com/?saddr=&daddr=${location.latitude},${location.longitude}&directionsmode=driving';
  String googleUrl = 'https://www.google.com/maps/search/?api=1&query=${location.latitude},${location.longitude}';

  Uri appleUri = Uri.parse(appleUrl);
  Uri googleUri = Uri.parse(googleUrl);

  if (Platform.isIOS) {
    if (await canLaunchUrl(appleUri)) {
      await launchUrl(appleUri, mode: LaunchMode.externalApplication);
    } else {
      if (await canLaunchUrl(googleUri)) {
        await launchUrl(googleUri, mode: LaunchMode.externalApplication);
      }
    }
  } else {
    if (await canLaunchUrl(googleUri)) {
      await launchUrl(googleUri, mode: LaunchMode.externalApplication);
    }
  }
}
