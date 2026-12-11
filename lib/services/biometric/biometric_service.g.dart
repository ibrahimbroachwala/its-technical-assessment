// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'biometric_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BiometricUtil)
final biometricUtilProvider = BiometricUtilProvider._();

final class BiometricUtilProvider
    extends $AsyncNotifierProvider<BiometricUtil, BiometricState> {
  BiometricUtilProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'biometricUtilProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$biometricUtilHash();

  @$internal
  @override
  BiometricUtil create() => BiometricUtil();
}

String _$biometricUtilHash() => r'9cd4a9af56c548f200b08531e9aee1ad8adc2f32';

abstract class _$BiometricUtil extends $AsyncNotifier<BiometricState> {
  FutureOr<BiometricState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<BiometricState>, BiometricState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<BiometricState>, BiometricState>,
              AsyncValue<BiometricState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
