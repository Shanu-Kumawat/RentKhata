// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'biometric_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for biometric service instance.

@ProviderFor(biometricService)
final biometricServiceProvider = BiometricServiceProvider._();

/// Provider for biometric service instance.

final class BiometricServiceProvider
    extends
        $FunctionalProvider<
          BiometricService,
          BiometricService,
          BiometricService
        >
    with $Provider<BiometricService> {
  /// Provider for biometric service instance.
  BiometricServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'biometricServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$biometricServiceHash();

  @$internal
  @override
  $ProviderElement<BiometricService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BiometricService create(Ref ref) {
    return biometricService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BiometricService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BiometricService>(value),
    );
  }
}

String _$biometricServiceHash() => r'd13b3194e57bb984c452857712b3300be3bc3346';

/// Provider to check device biometric support.

@ProviderFor(biometricSupport)
final biometricSupportProvider = BiometricSupportProvider._();

/// Provider to check device biometric support.

final class BiometricSupportProvider
    extends
        $FunctionalProvider<
          AsyncValue<BiometricSupport>,
          BiometricSupport,
          FutureOr<BiometricSupport>
        >
    with $FutureModifier<BiometricSupport>, $FutureProvider<BiometricSupport> {
  /// Provider to check device biometric support.
  BiometricSupportProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'biometricSupportProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$biometricSupportHash();

  @$internal
  @override
  $FutureProviderElement<BiometricSupport> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<BiometricSupport> create(Ref ref) {
    return biometricSupport(ref);
  }
}

String _$biometricSupportHash() => r'c0edc99afcdf40e6118a45527e562e8bbd0c1abd';

/// Notifier for managing app lock state.

@ProviderFor(AppLockState)
final appLockStateProvider = AppLockStateProvider._();

/// Notifier for managing app lock state.
final class AppLockStateProvider extends $NotifierProvider<AppLockState, bool> {
  /// Notifier for managing app lock state.
  AppLockStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLockStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLockStateHash();

  @$internal
  @override
  AppLockState create() => AppLockState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$appLockStateHash() => r'607e94a4fac93f3df3bb9f00f516ec735f1ab932';

/// Notifier for managing app lock state.

abstract class _$AppLockState extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
