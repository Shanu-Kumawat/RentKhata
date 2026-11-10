// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_settings_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for managing notification settings

@ProviderFor(NotificationSettingsNotifier)
final notificationSettingsProvider = NotificationSettingsNotifierProvider._();

/// Provider for managing notification settings
final class NotificationSettingsNotifierProvider
    extends
        $NotifierProvider<
          NotificationSettingsNotifier,
          NotificationSettingsState
        > {
  /// Provider for managing notification settings
  NotificationSettingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationSettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationSettingsNotifierHash();

  @$internal
  @override
  NotificationSettingsNotifier create() => NotificationSettingsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationSettingsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationSettingsState>(value),
    );
  }
}

String _$notificationSettingsNotifierHash() =>
    r'0d8cda82a4ef42574b3702d337c756e2aba863dc';

/// Provider for managing notification settings

abstract class _$NotificationSettingsNotifier
    extends $Notifier<NotificationSettingsState> {
  NotificationSettingsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<NotificationSettingsState, NotificationSettingsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NotificationSettingsState, NotificationSettingsState>,
              NotificationSettingsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
