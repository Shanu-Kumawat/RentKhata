// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides dashboard summary.
/// Watches stream providers to auto-refresh when data changes.

@ProviderFor(dashboardSummary)
final dashboardSummaryProvider = DashboardSummaryProvider._();

/// Provides dashboard summary.
/// Watches stream providers to auto-refresh when data changes.

final class DashboardSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<DashboardSummary>,
          DashboardSummary,
          FutureOr<DashboardSummary>
        >
    with $FutureModifier<DashboardSummary>, $FutureProvider<DashboardSummary> {
  /// Provides dashboard summary.
  /// Watches stream providers to auto-refresh when data changes.
  DashboardSummaryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardSummaryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardSummaryHash();

  @$internal
  @override
  $FutureProviderElement<DashboardSummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DashboardSummary> create(Ref ref) {
    return dashboardSummary(ref);
  }
}

String _$dashboardSummaryHash() => r'a80b517b9226568b829b6bb47057131d68299c49';

/// Watch landlord profile.

@ProviderFor(landlordStream)
final landlordStreamProvider = LandlordStreamProvider._();

/// Watch landlord profile.

final class LandlordStreamProvider
    extends
        $FunctionalProvider<AsyncValue<Landlord?>, Landlord?, Stream<Landlord?>>
    with $FutureModifier<Landlord?>, $StreamProvider<Landlord?> {
  /// Watch landlord profile.
  LandlordStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'landlordStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$landlordStreamHash();

  @$internal
  @override
  $StreamProviderElement<Landlord?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Landlord?> create(Ref ref) {
    return landlordStream(ref);
  }
}

String _$landlordStreamHash() => r'7b20d250d031f30108867ec96f3bbcd0907735a7';

/// Check if is first launch (onboarding not completed).

@ProviderFor(isFirstLaunch)
final isFirstLaunchProvider = IsFirstLaunchProvider._();

/// Check if is first launch (onboarding not completed).

final class IsFirstLaunchProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Check if is first launch (onboarding not completed).
  IsFirstLaunchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isFirstLaunchProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isFirstLaunchHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return isFirstLaunch(ref);
  }
}

String _$isFirstLaunchHash() => r'2c48befbb3e58277d3e7b6db3952058d5345e417';

/// Get landlord profile.

@ProviderFor(landlord)
final landlordProvider = LandlordProvider._();

/// Get landlord profile.

final class LandlordProvider
    extends
        $FunctionalProvider<
          AsyncValue<Landlord?>,
          Landlord?,
          FutureOr<Landlord?>
        >
    with $FutureModifier<Landlord?>, $FutureProvider<Landlord?> {
  /// Get landlord profile.
  LandlordProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'landlordProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$landlordHash();

  @$internal
  @override
  $FutureProviderElement<Landlord?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Landlord?> create(Ref ref) {
    return landlord(ref);
  }
}

String _$landlordHash() => r'afad6822db8ae00a4ddde075fcd590d61dce5802';

/// Selected dashboard month.

@ProviderFor(DashboardMonth)
final dashboardMonthProvider = DashboardMonthProvider._();

/// Selected dashboard month.
final class DashboardMonthProvider
    extends $NotifierProvider<DashboardMonth, DateTime> {
  /// Selected dashboard month.
  DashboardMonthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardMonthProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardMonthHash();

  @$internal
  @override
  DashboardMonth create() => DashboardMonth();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$dashboardMonthHash() => r'6612d9fae09ac81b7a4a7bef1046e19052f80e72';

/// Selected dashboard month.

abstract class _$DashboardMonth extends $Notifier<DateTime> {
  DateTime build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DateTime, DateTime>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime, DateTime>,
              DateTime,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Provides financial summary filtered by month.

@ProviderFor(filteredFinancials)
final filteredFinancialsProvider = FilteredFinancialsProvider._();

/// Provides financial summary filtered by month.

final class FilteredFinancialsProvider
    extends
        $FunctionalProvider<
          AsyncValue<FilteredFinancialSummary>,
          FilteredFinancialSummary,
          FutureOr<FilteredFinancialSummary>
        >
    with
        $FutureModifier<FilteredFinancialSummary>,
        $FutureProvider<FilteredFinancialSummary> {
  /// Provides financial summary filtered by month.
  FilteredFinancialsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredFinancialsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredFinancialsHash();

  @$internal
  @override
  $FutureProviderElement<FilteredFinancialSummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FilteredFinancialSummary> create(Ref ref) {
    return filteredFinancials(ref);
  }
}

String _$filteredFinancialsHash() =>
    r'767adb6cfad1d5d70853b451d9762d198101929e';

/// Provides list of rooms with their status.

@ProviderFor(roomStatusList)
final roomStatusListProvider = RoomStatusListProvider._();

/// Provides list of rooms with their status.

final class RoomStatusListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<RoomStatusItem>>,
          List<RoomStatusItem>,
          FutureOr<List<RoomStatusItem>>
        >
    with
        $FutureModifier<List<RoomStatusItem>>,
        $FutureProvider<List<RoomStatusItem>> {
  /// Provides list of rooms with their status.
  RoomStatusListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'roomStatusListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$roomStatusListHash();

  @$internal
  @override
  $FutureProviderElement<List<RoomStatusItem>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<RoomStatusItem>> create(Ref ref) {
    return roomStatusList(ref);
  }
}

String _$roomStatusListHash() => r'44988f9a3f1360e194b18203a736a1684b094abe';
