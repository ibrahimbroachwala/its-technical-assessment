import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../providers/delivery_providers.dart';
import '../logging_service/logger.dart';

part 'notification_service.g.dart';

@riverpod
class FCMNotification extends _$FCMNotification {
  final messaging = FirebaseMessaging.instance;

  @override
  void build() {
    register();
  }

  void register() {
    messaging.onRegistered
        .listen((installationId) {
          ref.read(firestoreApiProvider).updateFCMId(installationId);
        })
        .onError((err) {
          logDebug(err.toString());
        });
  }

  Future<void> requestPermission() async {
    // You may set the permission requests to "provisional" which allows the user to choose what type
    // of notifications they would like to receive once the user receives a notification.
    await FirebaseMessaging.instance.requestPermission();

    // For apple platforms, make sure the APNS token is available before making any FCM plugin API calls
    await FirebaseMessaging.instance.getAPNSToken();
  }
}
