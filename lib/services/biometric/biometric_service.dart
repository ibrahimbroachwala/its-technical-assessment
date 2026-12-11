// file: biometric_service.dart
import 'dart:developer' show log;
import 'dart:io' show Platform;

import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'biometric_service.g.dart';

@Riverpod(keepAlive: true)
class BiometricUtil extends _$BiometricUtil {
  static final LocalAuthentication _auth = LocalAuthentication();

  @override
  FutureOr<BiometricState> build() async {
    await initialize();
    return BiometricState.none;
  }

  // Cached values (initialize once on startup; call refresh() on resume)
  static List<BiometricType> _availableBiometrics = <BiometricType>[];
  static bool _canCheckBiometrics = false;
  static _BiometricSupportState _supportState = _BiometricSupportState.unsupported;

  /// Call once at app startup to prime the data.
  Future<void> initialize() async {
    _supportState = await _isDeviceSupported();
    _canCheckBiometrics = await _canAuthenticateWithBiometrics();
    _availableBiometrics = await _getAvailableBiometrics();
  }

  // Internal checks
  static Future<_BiometricSupportState> _isDeviceSupported() async {
    try {
      final isSupported = await _auth.isDeviceSupported();
      return isSupported ? _BiometricSupportState.supported : _BiometricSupportState.unsupported;
    } on PlatformException catch (e) {
      log('Error checking device support: ${e.message}');
      return _BiometricSupportState.unknown;
    }
  }

  Future<bool> _canAuthenticateWithBiometrics() async {
    try {
      if (_supportState == _BiometricSupportState.supported) {
        return await _auth.canCheckBiometrics;
      }
      return false;
    } on PlatformException catch (e) {
      log('Error checking biometrics: ${e.message}');
      return false;
    }
  }

  Future<List<BiometricType>> _getAvailableBiometrics() async {
    try {
      return await _auth.getAvailableBiometrics();
    } on PlatformException catch (e) {
      log('Error getting available biometrics: ${e.message}');
      return <BiometricType>[];
    }
  }

  // Convenience flags used by UI
  bool get supportsFaceId => Platform.isIOS && _availableBiometrics.contains(BiometricType.face);

  bool get _deviceHasBiometricsEnabled =>
      _availableBiometrics.contains(BiometricType.face) ||
      _availableBiometrics.contains(BiometricType.fingerprint) ||
      _availableBiometrics.contains(BiometricType.weak) ||
      _availableBiometrics.contains(BiometricType.strong);

  bool get _deviceHasBiometricsCapabilityAndHasBiometricsEnabled =>
      _deviceHasBiometricCapability && _deviceHasBiometricsEnabled;

  bool get _deviceHasBiometricCapability => _supportState == _BiometricSupportState.supported && _canCheckBiometrics;

  /// Show the system auth UI and return true if the user authenticates.
  /// We intentionally do not implement platform-specific error handling here;
  /// add logic in the catch block for NotEnrolled / LockedOut / UserCanceled etc.
  Future<void> authenticate() async {
    if (!_deviceHasBiometricsCapabilityAndHasBiometricsEnabled) {
      log('Device cannot authenticate with biometric');
      state = const AsyncData(BiometricState.unlocked);
      return;
    }
    try {
      final didAuthenticate = await _auth.authenticate(
        localizedReason: 'Please authenticate to proceed',
        biometricOnly: true,
      );
      if (didAuthenticate) {
        state = const AsyncData(BiometricState.unlocked);
      } else {
        state = const AsyncData(BiometricState.locked);
      }
    } catch (e) {
      state = const AsyncData(BiometricState.locked);
      // Add platform-specific error handling here (e.g., NotEnrolled -> guide user to settings)
      log('Authentication error: $e');
      return;
    }
  }

  void lock() => state = const AsyncData(BiometricState.locked);
  bool isUnlocked() => state.value == BiometricState.unlocked;
}

enum BiometricState { locked, unlocked, none }

enum _BiometricSupportState { unknown, supported, unsupported }
