// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SearchController)
final searchControllerProvider = SearchControllerProvider._();

final class SearchControllerProvider
    extends $NotifierProvider<SearchController, String> {
  SearchControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchControllerHash();

  @$internal
  @override
  SearchController create() => SearchController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$searchControllerHash() => r'f7cb41d4d2e8f867d4b14a885e161947c08c97ae';

abstract class _$SearchController extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(FilterController)
final filterControllerProvider = FilterControllerProvider._();

final class FilterControllerProvider
    extends $NotifierProvider<FilterController, DeliveryStatus?> {
  FilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filterControllerHash();

  @$internal
  @override
  FilterController create() => FilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeliveryStatus? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeliveryStatus?>(value),
    );
  }
}

String _$filterControllerHash() => r'6ba385958689e1b718ebc375ad7951c8b51c860b';

abstract class _$FilterController extends $Notifier<DeliveryStatus?> {
  DeliveryStatus? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DeliveryStatus?, DeliveryStatus?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DeliveryStatus?, DeliveryStatus?>,
              DeliveryStatus?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
