import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'domain/providers/shared_pref_provider.dart';
import 'router/app_router.dart';

// import 'firebase_options.dart';

void main() async {
  await runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      await Firebase.initializeApp();

      final prefs = await SharedPreferences.getInstance();

      runApp(ProviderScope(overrides: [sharedPreferencesProvider.overrideWithValue(prefs)], child: App()));
    },
    (error, stack) {
      print(error.toString());
    },
  );
}

class App extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(debugShowCheckedModeBanner: false, routerConfig: router);
  }
}
