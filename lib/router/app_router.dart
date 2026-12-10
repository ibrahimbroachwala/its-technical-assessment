import 'dart:async';

import 'package:delivery_tracker/domain/providers/auth_providers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:delivery_tracker/presentation/screens/auth/login_screen.dart';
import 'package:delivery_tracker/presentation/screens/home/home_screen.dart';
import '../presentation/screens/map/map_screen.dart';
import '../presentation/screens/qr_scanner/qr_scanner_screen.dart';
import 'route_names.dart';

part 'app_router.g.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

@Riverpod(keepAlive: true)
RouterConfig<Object> appRouter(Ref ref) {
  return GoRouter(
    initialLocation: RoutePaths.login,
    debugLogDiagnostics: true,
    navigatorKey: navigatorKey,
    refreshListenable: GoRouterRefreshStream(FirebaseAuth.instance.authStateChanges()),
    redirect: (context, state) {
      final isLoggedIn = ref.read(authRepositoryProvider).isLoggedIn();
      final isLoggingIn = state.matchedLocation == RoutePaths.login;

      if (!isLoggedIn && !isLoggingIn) return RoutePaths.login;
      if (isLoggedIn && isLoggingIn) return RoutePaths.home;
      return null;
    },
    routes: [
      GoRoute(path: RoutePaths.login, name: RouteNames.login, builder: (context, state) => LoginScreen()),
      GoRoute(path: RoutePaths.home, name: RouteNames.home, builder: (context, state) => const HomeScreen()),
      GoRoute(path: RoutePaths.map, name: RouteNames.map, builder: (context, state) => const MapScreen()),
      GoRoute(path: RoutePaths.qr, name: RouteNames.qr, builder: (context, state) => const QrScannerScreen()),
    ],
  );
}

// A handy notifier copied from my previous projects for listening to a stream and notifying listeners when it emits a new value.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
