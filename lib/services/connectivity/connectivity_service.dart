import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

part 'connectivity_service.g.dart';

@Riverpod(keepAlive: true)
Stream<bool> isOnline(Ref ref) {
  return Connectivity().onConnectivityChanged.map((results) {
    return !results.contains(ConnectivityResult.none);
  });
}
