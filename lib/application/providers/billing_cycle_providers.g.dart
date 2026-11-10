// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'billing_cycle_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Configuration provider for billing attention thresholds.
/// Uses settings from database.

@ProviderFor(billingAttentionConfig)
final billingAttentionConfigProvider = BillingAttentionConfigProvider._();

/// Configuration provider for billing attention thresholds.
/// Uses settings from database.

final class BillingAttentionConfigProvider
    extends
        $FunctionalProvider<
          AsyncValue<BillingAttentionConfig>,
          BillingAttentionConfig,
          FutureOr<BillingAttentionConfig>
        >
    with
        $FutureModifier<BillingAttentionConfig>,
        $FutureProvider<BillingAttentionConfig> {
  /// Configuration provider for billing attention thresholds.
  /// Uses settings from database.
  BillingAttentionConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billingAttentionConfigProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billingAttentionConfigHash();

  @$internal
  @override
  $FutureProviderElement<BillingAttentionConfig> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<BillingAttentionConfig> create(Ref ref) {
    return billingAttentionConfig(ref);
  }
}

String _$billingAttentionConfigHash() =>
    r'ce850554deb588b1dfe44291a38f84319b020ea5';

/// Get the current billing cycle for an occupancy.
///
/// Returns the cycle containing today's date, calculated from the
/// occupancy's move-in date using date-to-date based logic.

@ProviderFor(currentBillingCycle)
final currentBillingCycleProvider = CurrentBillingCycleFamily._();

/// Get the current billing cycle for an occupancy.
///
/// Returns the cycle containing today's date, calculated from the
/// occupancy's move-in date using date-to-date based logic.

final class CurrentBillingCycleProvider
    extends $FunctionalProvider<BillingCycle, BillingCycle, BillingCycle>
    with $Provider<BillingCycle> {
  /// Get the current billing cycle for an occupancy.
  ///
  /// Returns the cycle containing today's date, calculated from the
  /// occupancy's move-in date using date-to-date based logic.
  CurrentBillingCycleProvider._({
    required CurrentBillingCycleFamily super.from,
    required Occupancy super.argument,
  }) : super(
         retry: null,
         name: r'currentBillingCycleProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$currentBillingCycleHash();

  @override
  String toString() {
    return r'currentBillingCycleProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<BillingCycle> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BillingCycle create(Ref ref) {
    final argument = this.argument as Occupancy;
    return currentBillingCycle(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BillingCycle value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BillingCycle>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CurrentBillingCycleProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$currentBillingCycleHash() =>
    r'36642dfe04c7594629dec705f7485792e5a66560';

/// Get the current billing cycle for an occupancy.
///
/// Returns the cycle containing today's date, calculated from the
/// occupancy's move-in date using date-to-date based logic.

final class CurrentBillingCycleFamily extends $Family
    with $FunctionalFamilyOverride<BillingCycle, Occupancy> {
  CurrentBillingCycleFamily._()
    : super(
        retry: null,
        name: r'currentBillingCycleProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get the current billing cycle for an occupancy.
  ///
  /// Returns the cycle containing today's date, calculated from the
  /// occupancy's move-in date using date-to-date based logic.

  CurrentBillingCycleProvider call(Occupancy occupancy) =>
      CurrentBillingCycleProvider._(argument: occupancy, from: this);

  @override
  String toString() => r'currentBillingCycleProvider';
}

/// Get the next billing cycle that needs a bill.
///
/// Logic:
/// 1. Start from cycle 0 (first cycle from move-in date)
/// 2. For each cycle, check if a rent bill exists covering that period
/// 3. Return the first cycle that has no matching bill

@ProviderFor(nextBillingCycleFor)
final nextBillingCycleForProvider = NextBillingCycleForFamily._();

/// Get the next billing cycle that needs a bill.
///
/// Logic:
/// 1. Start from cycle 0 (first cycle from move-in date)
/// 2. For each cycle, check if a rent bill exists covering that period
/// 3. Return the first cycle that has no matching bill

final class NextBillingCycleForProvider
    extends
        $FunctionalProvider<
          AsyncValue<BillingCycle>,
          BillingCycle,
          FutureOr<BillingCycle>
        >
    with $FutureModifier<BillingCycle>, $FutureProvider<BillingCycle> {
  /// Get the next billing cycle that needs a bill.
  ///
  /// Logic:
  /// 1. Start from cycle 0 (first cycle from move-in date)
  /// 2. For each cycle, check if a rent bill exists covering that period
  /// 3. Return the first cycle that has no matching bill
  NextBillingCycleForProvider._({
    required NextBillingCycleForFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'nextBillingCycleForProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$nextBillingCycleForHash();

  @override
  String toString() {
    return r'nextBillingCycleForProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<BillingCycle> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<BillingCycle> create(Ref ref) {
    final argument = this.argument as int;
    return nextBillingCycleFor(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is NextBillingCycleForProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$nextBillingCycleForHash() =>
    r'0282ed5b592a3c9c825f373ddfe79612508412e2';

/// Get the next billing cycle that needs a bill.
///
/// Logic:
/// 1. Start from cycle 0 (first cycle from move-in date)
/// 2. For each cycle, check if a rent bill exists covering that period
/// 3. Return the first cycle that has no matching bill

final class NextBillingCycleForFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<BillingCycle>, int> {
  NextBillingCycleForFamily._()
    : super(
        retry: null,
        name: r'nextBillingCycleForProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get the next billing cycle that needs a bill.
  ///
  /// Logic:
  /// 1. Start from cycle 0 (first cycle from move-in date)
  /// 2. For each cycle, check if a rent bill exists covering that period
  /// 3. Return the first cycle that has no matching bill

  NextBillingCycleForProvider call(int occupancyId) =>
      NextBillingCycleForProvider._(argument: occupancyId, from: this);

  @override
  String toString() => r'nextBillingCycleForProvider';
}

/// Get the next billing cycle for a specific bill type.
///
/// Each bill type has its own cycle progression. For example:
/// - Rent might be on cycle 5 (advance payment)
/// - Electricity might be on cycle 2 (behind on bills)
///
/// This allows independent tracking per bill type.

@ProviderFor(nextBillingCycleForBillType)
final nextBillingCycleForBillTypeProvider =
    NextBillingCycleForBillTypeFamily._();

/// Get the next billing cycle for a specific bill type.
///
/// Each bill type has its own cycle progression. For example:
/// - Rent might be on cycle 5 (advance payment)
/// - Electricity might be on cycle 2 (behind on bills)
///
/// This allows independent tracking per bill type.

final class NextBillingCycleForBillTypeProvider
    extends
        $FunctionalProvider<
          AsyncValue<BillingCycle>,
          BillingCycle,
          FutureOr<BillingCycle>
        >
    with $FutureModifier<BillingCycle>, $FutureProvider<BillingCycle> {
  /// Get the next billing cycle for a specific bill type.
  ///
  /// Each bill type has its own cycle progression. For example:
  /// - Rent might be on cycle 5 (advance payment)
  /// - Electricity might be on cycle 2 (behind on bills)
  ///
  /// This allows independent tracking per bill type.
  NextBillingCycleForBillTypeProvider._({
    required NextBillingCycleForBillTypeFamily super.from,
    required (int, BillType) super.argument,
  }) : super(
         retry: null,
         name: r'nextBillingCycleForBillTypeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$nextBillingCycleForBillTypeHash();

  @override
  String toString() {
    return r'nextBillingCycleForBillTypeProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<BillingCycle> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<BillingCycle> create(Ref ref) {
    final argument = this.argument as (int, BillType);
    return nextBillingCycleForBillType(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is NextBillingCycleForBillTypeProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$nextBillingCycleForBillTypeHash() =>
    r'2d96ac61e8053889b1daed3fc75c7d56ccab3caf';

/// Get the next billing cycle for a specific bill type.
///
/// Each bill type has its own cycle progression. For example:
/// - Rent might be on cycle 5 (advance payment)
/// - Electricity might be on cycle 2 (behind on bills)
///
/// This allows independent tracking per bill type.

final class NextBillingCycleForBillTypeFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<BillingCycle>, (int, BillType)> {
  NextBillingCycleForBillTypeFamily._()
    : super(
        retry: null,
        name: r'nextBillingCycleForBillTypeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get the next billing cycle for a specific bill type.
  ///
  /// Each bill type has its own cycle progression. For example:
  /// - Rent might be on cycle 5 (advance payment)
  /// - Electricity might be on cycle 2 (behind on bills)
  ///
  /// This allows independent tracking per bill type.

  NextBillingCycleForBillTypeProvider call(
    int occupancyId,
    BillType billType,
  ) => NextBillingCycleForBillTypeProvider._(
    argument: (occupancyId, billType),
    from: this,
  );

  @override
  String toString() => r'nextBillingCycleForBillTypeProvider';
}

/// Get ALL unbilled cycles for a specific bill type up to current date.
///
/// Returns a list of ALL cycles that are missing bills, allowing the
/// attention list to show multiple overdue cycles per bill type.

@ProviderFor(allUnbilledCyclesForBillType)
final allUnbilledCyclesForBillTypeProvider =
    AllUnbilledCyclesForBillTypeFamily._();

/// Get ALL unbilled cycles for a specific bill type up to current date.
///
/// Returns a list of ALL cycles that are missing bills, allowing the
/// attention list to show multiple overdue cycles per bill type.

final class AllUnbilledCyclesForBillTypeProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<BillingCycle>>,
          List<BillingCycle>,
          FutureOr<List<BillingCycle>>
        >
    with
        $FutureModifier<List<BillingCycle>>,
        $FutureProvider<List<BillingCycle>> {
  /// Get ALL unbilled cycles for a specific bill type up to current date.
  ///
  /// Returns a list of ALL cycles that are missing bills, allowing the
  /// attention list to show multiple overdue cycles per bill type.
  AllUnbilledCyclesForBillTypeProvider._({
    required AllUnbilledCyclesForBillTypeFamily super.from,
    required (int, BillType) super.argument,
  }) : super(
         retry: null,
         name: r'allUnbilledCyclesForBillTypeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$allUnbilledCyclesForBillTypeHash();

  @override
  String toString() {
    return r'allUnbilledCyclesForBillTypeProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<BillingCycle>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<BillingCycle>> create(Ref ref) {
    final argument = this.argument as (int, BillType);
    return allUnbilledCyclesForBillType(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is AllUnbilledCyclesForBillTypeProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$allUnbilledCyclesForBillTypeHash() =>
    r'0efb776b3cb5c9a40a990c690bce20c0116237c5';

/// Get ALL unbilled cycles for a specific bill type up to current date.
///
/// Returns a list of ALL cycles that are missing bills, allowing the
/// attention list to show multiple overdue cycles per bill type.

final class AllUnbilledCyclesForBillTypeFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<BillingCycle>>,
          (int, BillType)
        > {
  AllUnbilledCyclesForBillTypeFamily._()
    : super(
        retry: null,
        name: r'allUnbilledCyclesForBillTypeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get ALL unbilled cycles for a specific bill type up to current date.
  ///
  /// Returns a list of ALL cycles that are missing bills, allowing the
  /// attention list to show multiple overdue cycles per bill type.

  AllUnbilledCyclesForBillTypeProvider call(
    int occupancyId,
    BillType billType,
  ) => AllUnbilledCyclesForBillTypeProvider._(
    argument: (occupancyId, billType),
    from: this,
  );

  @override
  String toString() => r'allUnbilledCyclesForBillTypeProvider';
}

/// Get billing attention items for a single occupancy.
///
/// Returns a list of attention items - one for EACH unbilled cycle that:
/// - Has date-to-date billing enabled in settings
/// - Has a cycle needing attention (due soon or overdue)

@ProviderFor(billingStatusFor)
final billingStatusForProvider = BillingStatusForFamily._();

/// Get billing attention items for a single occupancy.
///
/// Returns a list of attention items - one for EACH unbilled cycle that:
/// - Has date-to-date billing enabled in settings
/// - Has a cycle needing attention (due soon or overdue)

final class BillingStatusForProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<BillingAttentionItem>>,
          List<BillingAttentionItem>,
          FutureOr<List<BillingAttentionItem>>
        >
    with
        $FutureModifier<List<BillingAttentionItem>>,
        $FutureProvider<List<BillingAttentionItem>> {
  /// Get billing attention items for a single occupancy.
  ///
  /// Returns a list of attention items - one for EACH unbilled cycle that:
  /// - Has date-to-date billing enabled in settings
  /// - Has a cycle needing attention (due soon or overdue)
  BillingStatusForProvider._({
    required BillingStatusForFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'billingStatusForProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$billingStatusForHash();

  @override
  String toString() {
    return r'billingStatusForProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<BillingAttentionItem>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<BillingAttentionItem>> create(Ref ref) {
    final argument = this.argument as int;
    return billingStatusFor(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BillingStatusForProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$billingStatusForHash() => r'0d87d2fdc65a58bf6a37f2840d2adf9e4ef999fa';

/// Get billing attention items for a single occupancy.
///
/// Returns a list of attention items - one for EACH unbilled cycle that:
/// - Has date-to-date billing enabled in settings
/// - Has a cycle needing attention (due soon or overdue)

final class BillingStatusForFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<BillingAttentionItem>>, int> {
  BillingStatusForFamily._()
    : super(
        retry: null,
        name: r'billingStatusForProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get billing attention items for a single occupancy.
  ///
  /// Returns a list of attention items - one for EACH unbilled cycle that:
  /// - Has date-to-date billing enabled in settings
  /// - Has a cycle needing attention (due soon or overdue)

  BillingStatusForProvider call(int occupancyId) =>
      BillingStatusForProvider._(argument: occupancyId, from: this);

  @override
  String toString() => r'billingStatusForProvider';
}

/// Get all occupancies that need billing attention.
///
/// Returns a list of attention items across all occupancies and bill types.
/// Each item represents a specific bill type for an occupancy that needs attention.
///
/// Sorted by urgency (overdue first, then by days until due).

@ProviderFor(billingAttentionList)
final billingAttentionListProvider = BillingAttentionListProvider._();

/// Get all occupancies that need billing attention.
///
/// Returns a list of attention items across all occupancies and bill types.
/// Each item represents a specific bill type for an occupancy that needs attention.
///
/// Sorted by urgency (overdue first, then by days until due).

final class BillingAttentionListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<BillingAttentionItem>>,
          List<BillingAttentionItem>,
          FutureOr<List<BillingAttentionItem>>
        >
    with
        $FutureModifier<List<BillingAttentionItem>>,
        $FutureProvider<List<BillingAttentionItem>> {
  /// Get all occupancies that need billing attention.
  ///
  /// Returns a list of attention items across all occupancies and bill types.
  /// Each item represents a specific bill type for an occupancy that needs attention.
  ///
  /// Sorted by urgency (overdue first, then by days until due).
  BillingAttentionListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billingAttentionListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billingAttentionListHash();

  @$internal
  @override
  $FutureProviderElement<List<BillingAttentionItem>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<BillingAttentionItem>> create(Ref ref) {
    return billingAttentionList(ref);
  }
}

String _$billingAttentionListHash() =>
    r'70ab1d171557f6828567d875d220979eb18bd1c6';

/// Count of occupancies needing billing attention.

@ProviderFor(billingAttentionCount)
final billingAttentionCountProvider = BillingAttentionCountProvider._();

/// Count of occupancies needing billing attention.

final class BillingAttentionCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// Count of occupancies needing billing attention.
  BillingAttentionCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billingAttentionCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billingAttentionCountHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return billingAttentionCount(ref);
  }
}

String _$billingAttentionCountHash() =>
    r'c61f2b81b073ffde50a1dafa48588ffaabfe23fe';

/// Count of overdue billing cycles.

@ProviderFor(overdueBillingCount)
final overdueBillingCountProvider = OverdueBillingCountProvider._();

/// Count of overdue billing cycles.

final class OverdueBillingCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// Count of overdue billing cycles.
  OverdueBillingCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'overdueBillingCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$overdueBillingCountHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return overdueBillingCount(ref);
  }
}

String _$overdueBillingCountHash() =>
    r'085bb7c4338e6ad8d2cddcdf98ae6f8f508a6755';
