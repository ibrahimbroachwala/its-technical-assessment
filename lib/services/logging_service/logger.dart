import 'dart:developer' as developer;

void logDebug(String message) {
  developer.log(message, name: 'DeliveryTracker');
}

void logError(String message, StackTrace stackTrace) {
  developer.log(message, name: 'DeliveryTracker:Error', stackTrace: stackTrace);
}
