import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';

import 'data/repositories/local_repository.dart';
import 'providers/shared_pref_provider.dart';
import 'firebase_options.dart';
import 'presentation/styles/app_colors.dart';
import 'presentation/styles/app_theme.dart';
import 'providers/theme_provider.dart';
import 'router/app_router.dart';
import 'services/logging_service/logger.dart';

// import 'firebase_options.dart';

void main() async {
  await runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
      //Force persistence off for ios
      FirebaseFirestore.instance.settings = const Settings(persistenceEnabled: false);

      final prefs = await SharedPreferences.getInstance();
      await Hive.initFlutter();
      await Hive.openBox<String>(LocalDeliveryRepository.boxName);
      HiveLogger.level = HiveLoggerLevel.debug;

      runApp(
        ProviderScope(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
          child: ToastificationWrapper(child: App()),
        ),
      );
    },
    (error, stack) {
      logDebug(error.toString());
    },
  );
}

class App extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final selectedThemeMode = ref.watch(themeProvider);
    return MaterialApp.router(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: selectedThemeMode,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
