// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FCMNotification)
final fCMNotificationProvider = FCMNotificationProvider._();

final class FCMNotificationProvider
    extends $NotifierProvider<FCMNotification, void> {
  FCMNotificationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fCMNotificationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fCMNotificationHash();

  @$internal
  @override
  FCMNotification create() => FCMNotification();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$fCMNotificationHash() => r'bb3ce1b13214e5aeb18b17363a515fda5ae89ab2';

abstract class _$FCMNotification extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
