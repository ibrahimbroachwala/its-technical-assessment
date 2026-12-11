import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../providers/auth_providers.dart';
import '../../services/biometric/biometric_service.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final isLoggedIn = await ref.read(authRepositoryProvider).login(email, password);

      if (!isLoggedIn) {
        throw Exception('Login failed');
      }
    });
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }

  void logout() {
    ref.read(authRepositoryProvider).logout();
  }
}
