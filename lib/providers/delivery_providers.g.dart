// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(firestoreApi)
final firestoreApiProvider = FirestoreApiProvider._();

final class FirestoreApiProvider
    extends $FunctionalProvider<FirestoreAPI, FirestoreAPI, FirestoreAPI>
    with $Provider<FirestoreAPI> {
  FirestoreApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firestoreApiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firestoreApiHash();

  @$internal
  @override
  $ProviderElement<FirestoreAPI> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FirestoreAPI create(Ref ref) {
    return firestoreApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirestoreAPI value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirestoreAPI>(value),
    );
  }
}

String _$firestoreApiHash() => r'36701728f4ab68ad196e6319ab2e3ecf5a7407b3';

@ProviderFor(localDeliveryRepository)
final localDeliveryRepositoryProvider = LocalDeliveryRepositoryProvider._();

final class LocalDeliveryRepositoryProvider
    extends
        $FunctionalProvider<
          DeliveryRepository,
          DeliveryRepository,
          DeliveryRepository
        >
    with $Provider<DeliveryRepository> {
  LocalDeliveryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localDeliveryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localDeliveryRepositoryHash();

  @$internal
  @override
  $ProviderElement<DeliveryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeliveryRepository create(Ref ref) {
    return localDeliveryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeliveryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeliveryRepository>(value),
    );
  }
}

String _$localDeliveryRepositoryHash() =>
    r'35054f4871583dfa3d0fd64138314a53e781c308';

@ProviderFor(remoteDeliveryRepository)
final remoteDeliveryRepositoryProvider = RemoteDeliveryRepositoryProvider._();

final class RemoteDeliveryRepositoryProvider
    extends
        $FunctionalProvider<
          DeliveryRepository,
          DeliveryRepository,
          DeliveryRepository
        >
    with $Provider<DeliveryRepository> {
  RemoteDeliveryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'remoteDeliveryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$remoteDeliveryRepositoryHash();

  @$internal
  @override
  $ProviderElement<DeliveryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeliveryRepository create(Ref ref) {
    return remoteDeliveryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeliveryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeliveryRepository>(value),
    );
  }
}

String _$remoteDeliveryRepositoryHash() =>
    r'589d681e8ea40900da727eea3976e69dd0eb4e7d';
