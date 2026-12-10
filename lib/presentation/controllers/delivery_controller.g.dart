// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(deliveriesSortedByDistance)
final deliveriesSortedByDistanceProvider = DeliveriesSortedByDistanceFamily._();

final class DeliveriesSortedByDistanceProvider
    extends $FunctionalProvider<List<Delivery>, List<Delivery>, List<Delivery>>
    with $Provider<List<Delivery>> {
  DeliveriesSortedByDistanceProvider._({
    required DeliveriesSortedByDistanceFamily super.from,
    required LatLong? super.argument,
  }) : super(
         retry: null,
         name: r'deliveriesSortedByDistanceProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$deliveriesSortedByDistanceHash();

  @override
  String toString() {
    return r'deliveriesSortedByDistanceProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<List<Delivery>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Delivery> create(Ref ref) {
    final argument = this.argument as LatLong?;
    return deliveriesSortedByDistance(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Delivery> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Delivery>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is DeliveriesSortedByDistanceProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$deliveriesSortedByDistanceHash() =>
    r'ac864930afd4d15aeba4a7ae9e6ec6fd9a954d07';

final class DeliveriesSortedByDistanceFamily extends $Family
    with $FunctionalFamilyOverride<List<Delivery>, LatLong?> {
  DeliveriesSortedByDistanceFamily._()
    : super(
        retry: null,
        name: r'deliveriesSortedByDistanceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DeliveriesSortedByDistanceProvider call(LatLong? userLocation) =>
      DeliveriesSortedByDistanceProvider._(argument: userLocation, from: this);

  @override
  String toString() => r'deliveriesSortedByDistanceProvider';
}

@ProviderFor(DeliveryController)
final deliveryControllerProvider = DeliveryControllerProvider._();

final class DeliveryControllerProvider
    extends $AsyncNotifierProvider<DeliveryController, List<Delivery>> {
  DeliveryControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deliveryControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deliveryControllerHash();

  @$internal
  @override
  DeliveryController create() => DeliveryController();
}

String _$deliveryControllerHash() =>
    r'e85555b984738173921d246482216d401863cdf8';

abstract class _$DeliveryController extends $AsyncNotifier<List<Delivery>> {
  FutureOr<List<Delivery>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Delivery>>, List<Delivery>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Delivery>>, List<Delivery>>,
              AsyncValue<List<Delivery>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
