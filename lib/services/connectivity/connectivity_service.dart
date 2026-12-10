import 'dart:async';

import 'package:data_connection_checker_nulls/data_connection_checker_nulls.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

part 'connectivity_service.g.dart';

@Riverpod(keepAlive: true)
Stream<bool> isOnline(Ref ref) {
  return Connectivity().onConnectivityChanged.asyncMap((results) async {
    if (!results.contains(ConnectivityResult.none)) {
      if (await DataConnectionChecker().hasConnection) {
        return true;
      }
    }
    return false;
  });
}
