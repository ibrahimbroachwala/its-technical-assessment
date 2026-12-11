import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'shared_pref_provider.dart';

part 'theme_provider.g.dart';

@Riverpod(keepAlive: true)
class ThemeNotifier extends _$ThemeNotifier {
  static const prefkey = 'theme_mode';

  @override
  ThemeMode build() {
    final saved = ref.read(sharedPreferencesProvider).getString(prefkey);
    return ThemeMode.values.firstWhere((mode) => mode.name == saved, orElse: () => ThemeMode.system);
  }

  Future<void> setTheme(ThemeMode mode) async {
    state = mode;
    await ref.read(sharedPreferencesProvider).setString(prefkey, mode.name);
  }

  Future<void> toggleTheme() {
    final isDark =
        state == ThemeMode.dark ||
        (state == ThemeMode.system && WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark);

    return setTheme(isDark ? ThemeMode.light : ThemeMode.dark);
  }
}
