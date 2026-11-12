// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_scheduler.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider that schedules all notifications on app startup.
///
/// This should be watched in the app's root widget to ensure
/// notifications are always scheduled when the app starts.

@ProviderFor(scheduleAllNotifications)
final scheduleAllNotificationsProvider = ScheduleAllNotificationsProvider._();

/// Provider that schedules all notifications on app startup.
///
/// This should be watched in the app's root widget to ensure
/// notifications are always scheduled when the app starts.

final class ScheduleAllNotificationsProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Provider that schedules all notifications on app startup.
  ///
  /// This should be watched in the app's root widget to ensure
  /// notifications are always scheduled when the app starts.
  ScheduleAllNotificationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scheduleAllNotificationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scheduleAllNotificationsHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return scheduleAllNotifications(ref);
  }
}

String _$scheduleAllNotificationsHash() =>
    r'ca26d49ea2a72561ff0aaf6a0fbc02e7b7e4b27e';

/// Provider that ensures notifications are scheduled on app startup.
///
/// This is a simple wrapper that triggers the scheduling once
/// and doesn't retry on failure.

@ProviderFor(NotificationStartupScheduler)
final notificationStartupSchedulerProvider =
    NotificationStartupSchedulerProvider._();

/// Provider that ensures notifications are scheduled on app startup.
///
/// This is a simple wrapper that triggers the scheduling once
/// and doesn't retry on failure.
final class NotificationStartupSchedulerProvider
    extends $AsyncNotifierProvider<NotificationStartupScheduler, bool> {
  /// Provider that ensures notifications are scheduled on app startup.
  ///
  /// This is a simple wrapper that triggers the scheduling once
  /// and doesn't retry on failure.
  NotificationStartupSchedulerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationStartupSchedulerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationStartupSchedulerHash();

  @$internal
  @override
  NotificationStartupScheduler create() => NotificationStartupScheduler();
}

String _$notificationStartupSchedulerHash() =>
    r'cfa560df0a60b9c83238bef9c9792fedb8e7f671';

/// Provider that ensures notifications are scheduled on app startup.
///
/// This is a simple wrapper that triggers the scheduling once
/// and doesn't retry on failure.

abstract class _$NotificationStartupScheduler extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
