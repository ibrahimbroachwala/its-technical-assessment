// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(unsyncedCount)
final unsyncedCountProvider = UnsyncedCountProvider._();

final class UnsyncedCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  UnsyncedCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unsyncedCountProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unsyncedCountHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return unsyncedCount(ref);
  }
}

String _$unsyncedCountHash() => r'80bccc3db8c0ba875b1b15ff759ff11b9350d9ce';

@ProviderFor(SyncService)
final syncServiceProvider = SyncServiceProvider._();

final class SyncServiceProvider
    extends $AsyncNotifierProvider<SyncService, SyncStatus> {
  SyncServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncServiceHash();

  @$internal
  @override
  SyncService create() => SyncService();
}

String _$syncServiceHash() => r'4c32728470c1f582d32faa892b57afc20afa7c36';

abstract class _$SyncService extends $AsyncNotifier<SyncStatus> {
  FutureOr<SyncStatus> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SyncStatus>, SyncStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SyncStatus>, SyncStatus>,
              AsyncValue<SyncStatus>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
