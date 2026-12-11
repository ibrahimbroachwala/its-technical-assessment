// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(filteredDeliveries)
final filteredDeliveriesProvider = FilteredDeliveriesProvider._();

final class FilteredDeliveriesProvider
    extends $FunctionalProvider<List<Delivery>, List<Delivery>, List<Delivery>>
    with $Provider<List<Delivery>> {
  FilteredDeliveriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredDeliveriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredDeliveriesHash();

  @$internal
  @override
  $ProviderElement<List<Delivery>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Delivery> create(Ref ref) {
    return filteredDeliveries(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Delivery> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Delivery>>(value),
    );
  }
}

String _$filteredDeliveriesHash() =>
    r'52f284968a851e25e2593b39025beda5b43ab5f9';

@ProviderFor(sortedDeliveriesByDistance)
final sortedDeliveriesByDistanceProvider = SortedDeliveriesByDistanceFamily._();

final class SortedDeliveriesByDistanceProvider
    extends $FunctionalProvider<List<Delivery>, List<Delivery>, List<Delivery>>
    with $Provider<List<Delivery>> {
  SortedDeliveriesByDistanceProvider._({
    required SortedDeliveriesByDistanceFamily super.from,
    required LatLong? super.argument,
  }) : super(
         retry: null,
         name: r'sortedDeliveriesByDistanceProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sortedDeliveriesByDistanceHash();

  @override
  String toString() {
    return r'sortedDeliveriesByDistanceProvider'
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
    return sortedDeliveriesByDistance(ref, argument);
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
    return other is SortedDeliveriesByDistanceProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sortedDeliveriesByDistanceHash() =>
    r'adafd8deec5eb7a5d29b7be2f9c76c55c92e9aef';

final class SortedDeliveriesByDistanceFamily extends $Family
    with $FunctionalFamilyOverride<List<Delivery>, LatLong?> {
  SortedDeliveriesByDistanceFamily._()
    : super(
        retry: null,
        name: r'sortedDeliveriesByDistanceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SortedDeliveriesByDistanceProvider call(LatLong? userLocation) =>
      SortedDeliveriesByDistanceProvider._(argument: userLocation, from: this);

  @override
  String toString() => r'sortedDeliveriesByDistanceProvider';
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
    r'39998949ce9df0dd7e6c99dd945d1f724eba425d';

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
