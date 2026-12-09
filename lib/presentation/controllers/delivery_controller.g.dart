// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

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
    r'3c6a09b6f6fe36fcac063294ae358dd3606aea19';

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
