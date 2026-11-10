// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'billing_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Check if a bill type should use date-to-date cycles.

@ProviderFor(shouldUseDateToDate)
final shouldUseDateToDateProvider = ShouldUseDateToDateFamily._();

/// Check if a bill type should use date-to-date cycles.

final class ShouldUseDateToDateProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Check if a bill type should use date-to-date cycles.
  ShouldUseDateToDateProvider._({
    required ShouldUseDateToDateFamily super.from,
    required BillType super.argument,
  }) : super(
         retry: null,
         name: r'shouldUseDateToDateProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$shouldUseDateToDateHash();

  @override
  String toString() {
    return r'shouldUseDateToDateProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    final argument = this.argument as BillType;
    return shouldUseDateToDate(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ShouldUseDateToDateProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$shouldUseDateToDateHash() =>
    r'8424c3350c3591a723ee13417b272c50511d57d8';

/// Check if a bill type should use date-to-date cycles.

final class ShouldUseDateToDateFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<bool>, BillType> {
  ShouldUseDateToDateFamily._()
    : super(
        retry: null,
        name: r'shouldUseDateToDateProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Check if a bill type should use date-to-date cycles.

  ShouldUseDateToDateProvider call(BillType billType) =>
      ShouldUseDateToDateProvider._(argument: billType, from: this);

  @override
  String toString() => r'shouldUseDateToDateProvider';
}

@ProviderFor(billsStream)
final billsStreamProvider = BillsStreamProvider._();

final class BillsStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Bill>>,
          List<Bill>,
          Stream<List<Bill>>
        >
    with $FutureModifier<List<Bill>>, $StreamProvider<List<Bill>> {
  BillsStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billsStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billsStreamHash();

  @$internal
  @override
  $StreamProviderElement<List<Bill>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Bill>> create(Ref ref) {
    return billsStream(ref);
  }
}

String _$billsStreamHash() => r'f82256080fbcbfa67f306c94eb75318a60b3bb8a';

/// Get all bills.
/// Auto-refreshes when the stream emits.

@ProviderFor(bills)
final billsProvider = BillsProvider._();

/// Get all bills.
/// Auto-refreshes when the stream emits.

final class BillsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Bill>>,
          List<Bill>,
          FutureOr<List<Bill>>
        >
    with $FutureModifier<List<Bill>>, $FutureProvider<List<Bill>> {
  /// Get all bills.
  /// Auto-refreshes when the stream emits.
  BillsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billsHash();

  @$internal
  @override
  $FutureProviderElement<List<Bill>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Bill>> create(Ref ref) {
    return bills(ref);
  }
}

String _$billsHash() => r'b4a18ba14a83c89c3e0c26f7a2d86b0c9ce6aa7e';

/// Get bills for an occupancy.
/// Auto-refreshes by watching the stream.

@ProviderFor(billsForOccupancy)
final billsForOccupancyProvider = BillsForOccupancyFamily._();

/// Get bills for an occupancy.
/// Auto-refreshes by watching the stream.

final class BillsForOccupancyProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Bill>>,
          List<Bill>,
          FutureOr<List<Bill>>
        >
    with $FutureModifier<List<Bill>>, $FutureProvider<List<Bill>> {
  /// Get bills for an occupancy.
  /// Auto-refreshes by watching the stream.
  BillsForOccupancyProvider._({
    required BillsForOccupancyFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'billsForOccupancyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$billsForOccupancyHash();

  @override
  String toString() {
    return r'billsForOccupancyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Bill>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Bill>> create(Ref ref) {
    final argument = this.argument as int;
    return billsForOccupancy(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BillsForOccupancyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$billsForOccupancyHash() => r'bebfef601f937e7cb63a09d64ae58278b675f4cd';

/// Get bills for an occupancy.
/// Auto-refreshes by watching the stream.

final class BillsForOccupancyFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Bill>>, int> {
  BillsForOccupancyFamily._()
    : super(
        retry: null,
        name: r'billsForOccupancyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get bills for an occupancy.
  /// Auto-refreshes by watching the stream.

  BillsForOccupancyProvider call(int occupancyId) =>
      BillsForOccupancyProvider._(argument: occupancyId, from: this);

  @override
  String toString() => r'billsForOccupancyProvider';
}

/// Watch bills for an occupancy (auto-updates).

@ProviderFor(billsForOccupancyStream)
final billsForOccupancyStreamProvider = BillsForOccupancyStreamFamily._();

/// Watch bills for an occupancy (auto-updates).

final class BillsForOccupancyStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Bill>>,
          List<Bill>,
          Stream<List<Bill>>
        >
    with $FutureModifier<List<Bill>>, $StreamProvider<List<Bill>> {
  /// Watch bills for an occupancy (auto-updates).
  BillsForOccupancyStreamProvider._({
    required BillsForOccupancyStreamFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'billsForOccupancyStreamProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$billsForOccupancyStreamHash();

  @override
  String toString() {
    return r'billsForOccupancyStreamProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Bill>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Bill>> create(Ref ref) {
    final argument = this.argument as int;
    return billsForOccupancyStream(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BillsForOccupancyStreamProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$billsForOccupancyStreamHash() =>
    r'0a332992635714e05b5ab38ac93159786d97e979';

/// Watch bills for an occupancy (auto-updates).

final class BillsForOccupancyStreamFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Bill>>, int> {
  BillsForOccupancyStreamFamily._()
    : super(
        retry: null,
        name: r'billsForOccupancyStreamProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Watch bills for an occupancy (auto-updates).

  BillsForOccupancyStreamProvider call(int occupancyId) =>
      BillsForOccupancyStreamProvider._(argument: occupancyId, from: this);

  @override
  String toString() => r'billsForOccupancyStreamProvider';
}

/// Get a single bill by ID.

@ProviderFor(bill)
final billProvider = BillFamily._();

/// Get a single bill by ID.

final class BillProvider
    extends $FunctionalProvider<AsyncValue<Bill?>, Bill?, FutureOr<Bill?>>
    with $FutureModifier<Bill?>, $FutureProvider<Bill?> {
  /// Get a single bill by ID.
  BillProvider._({required BillFamily super.from, required int super.argument})
    : super(
        retry: null,
        name: r'billProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billHash();

  @override
  String toString() {
    return r'billProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Bill?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Bill?> create(Ref ref) {
    final argument = this.argument as int;
    return bill(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BillProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$billHash() => r'caf09a637268c302013bff4644d257bef3900532';

/// Get a single bill by ID.

final class BillFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Bill?>, int> {
  BillFamily._()
    : super(
        retry: null,
        name: r'billProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get a single bill by ID.

  BillProvider call(int id) => BillProvider._(argument: id, from: this);

  @override
  String toString() => r'billProvider';
}

/// Get a bill by ID with auto-refresh (watches occupancy stream for updates).

@ProviderFor(billById)
final billByIdProvider = BillByIdFamily._();

/// Get a bill by ID with auto-refresh (watches occupancy stream for updates).

final class BillByIdProvider
    extends $FunctionalProvider<AsyncValue<Bill?>, Bill?, FutureOr<Bill?>>
    with $FutureModifier<Bill?>, $FutureProvider<Bill?> {
  /// Get a bill by ID with auto-refresh (watches occupancy stream for updates).
  BillByIdProvider._({
    required BillByIdFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'billByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$billByIdHash();

  @override
  String toString() {
    return r'billByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Bill?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Bill?> create(Ref ref) {
    final argument = this.argument as int;
    return billById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is BillByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$billByIdHash() => r'392b977a5e140293f25c95ef55c11706f160d7ba';

/// Get a bill by ID with auto-refresh (watches occupancy stream for updates).

final class BillByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Bill?>, int> {
  BillByIdFamily._()
    : super(
        retry: null,
        name: r'billByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get a bill by ID with auto-refresh (watches occupancy stream for updates).

  BillByIdProvider call(int id) => BillByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'billByIdProvider';
}

/// Get last electricity bill for auto-fill.

@ProviderFor(lastElectricityBill)
final lastElectricityBillProvider = LastElectricityBillFamily._();

/// Get last electricity bill for auto-fill.

final class LastElectricityBillProvider
    extends $FunctionalProvider<AsyncValue<Bill?>, Bill?, FutureOr<Bill?>>
    with $FutureModifier<Bill?>, $FutureProvider<Bill?> {
  /// Get last electricity bill for auto-fill.
  LastElectricityBillProvider._({
    required LastElectricityBillFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'lastElectricityBillProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$lastElectricityBillHash();

  @override
  String toString() {
    return r'lastElectricityBillProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Bill?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Bill?> create(Ref ref) {
    final argument = this.argument as int;
    return lastElectricityBill(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LastElectricityBillProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$lastElectricityBillHash() =>
    r'd0dfae5f92c78e5c210dc79452cbc91939e060c2';

/// Get last electricity bill for auto-fill.

final class LastElectricityBillFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Bill?>, int> {
  LastElectricityBillFamily._()
    : super(
        retry: null,
        name: r'lastElectricityBillProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get last electricity bill for auto-fill.

  LastElectricityBillProvider call(int occupancyId) =>
      LastElectricityBillProvider._(argument: occupancyId, from: this);

  @override
  String toString() => r'lastElectricityBillProvider';
}

/// Get payments for a bill.
/// Auto-refreshes by watching the stream.

@ProviderFor(paymentsForBill)
final paymentsForBillProvider = PaymentsForBillFamily._();

/// Get payments for a bill.
/// Auto-refreshes by watching the stream.

final class PaymentsForBillProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Payment>>,
          List<Payment>,
          FutureOr<List<Payment>>
        >
    with $FutureModifier<List<Payment>>, $FutureProvider<List<Payment>> {
  /// Get payments for a bill.
  /// Auto-refreshes by watching the stream.
  PaymentsForBillProvider._({
    required PaymentsForBillFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'paymentsForBillProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$paymentsForBillHash();

  @override
  String toString() {
    return r'paymentsForBillProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Payment>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Payment>> create(Ref ref) {
    final argument = this.argument as int;
    return paymentsForBill(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PaymentsForBillProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$paymentsForBillHash() => r'3dcbfa79842c9146e70de3c02acd05b753bfd716';

/// Get payments for a bill.
/// Auto-refreshes by watching the stream.

final class PaymentsForBillFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Payment>>, int> {
  PaymentsForBillFamily._()
    : super(
        retry: null,
        name: r'paymentsForBillProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get payments for a bill.
  /// Auto-refreshes by watching the stream.

  PaymentsForBillProvider call(int billId) =>
      PaymentsForBillProvider._(argument: billId, from: this);

  @override
  String toString() => r'paymentsForBillProvider';
}

/// Watch payments for a bill (auto-updates).

@ProviderFor(paymentsForBillStream)
final paymentsForBillStreamProvider = PaymentsForBillStreamFamily._();

/// Watch payments for a bill (auto-updates).

final class PaymentsForBillStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Payment>>,
          List<Payment>,
          Stream<List<Payment>>
        >
    with $FutureModifier<List<Payment>>, $StreamProvider<List<Payment>> {
  /// Watch payments for a bill (auto-updates).
  PaymentsForBillStreamProvider._({
    required PaymentsForBillStreamFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'paymentsForBillStreamProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$paymentsForBillStreamHash();

  @override
  String toString() {
    return r'paymentsForBillStreamProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Payment>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Payment>> create(Ref ref) {
    final argument = this.argument as int;
    return paymentsForBillStream(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PaymentsForBillStreamProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$paymentsForBillStreamHash() =>
    r'3ff0d790f488571eafff1f5b3d6527197220445a';

/// Watch payments for a bill (auto-updates).

final class PaymentsForBillStreamFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Payment>>, int> {
  PaymentsForBillStreamFamily._()
    : super(
        retry: null,
        name: r'paymentsForBillStreamProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Watch payments for a bill (auto-updates).

  PaymentsForBillStreamProvider call(int billId) =>
      PaymentsForBillStreamProvider._(argument: billId, from: this);

  @override
  String toString() => r'paymentsForBillStreamProvider';
}

/// Get unpaid bills.
/// Auto-refreshes via periodic check.

@ProviderFor(unpaidBills)
final unpaidBillsProvider = UnpaidBillsProvider._();

/// Get unpaid bills.
/// Auto-refreshes via periodic check.

final class UnpaidBillsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Bill>>,
          List<Bill>,
          FutureOr<List<Bill>>
        >
    with $FutureModifier<List<Bill>>, $FutureProvider<List<Bill>> {
  /// Get unpaid bills.
  /// Auto-refreshes via periodic check.
  UnpaidBillsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unpaidBillsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unpaidBillsHash();

  @$internal
  @override
  $FutureProviderElement<List<Bill>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Bill>> create(Ref ref) {
    return unpaidBills(ref);
  }
}

String _$unpaidBillsHash() => r'7cd4cac99cb33fa924a9f6df50593bcb3f3514ad';

/// Get current electricity rate.

@ProviderFor(currentElectricityRate)
final currentElectricityRateProvider = CurrentElectricityRateProvider._();

/// Get current electricity rate.

final class CurrentElectricityRateProvider
    extends $FunctionalProvider<AsyncValue<double>, double, FutureOr<double>>
    with $FutureModifier<double>, $FutureProvider<double> {
  /// Get current electricity rate.
  CurrentElectricityRateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentElectricityRateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentElectricityRateHash();

  @$internal
  @override
  $FutureProviderElement<double> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<double> create(Ref ref) {
    return currentElectricityRate(ref);
  }
}

String _$currentElectricityRateHash() =>
    r'bcd8591826e7088a003ccda1e9b36a0819ca6b05';

/// Get all message templates.

@ProviderFor(messageTemplates)
final messageTemplatesProvider = MessageTemplatesProvider._();

/// Get all message templates.

final class MessageTemplatesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MessageTemplate>>,
          List<MessageTemplate>,
          FutureOr<List<MessageTemplate>>
        >
    with
        $FutureModifier<List<MessageTemplate>>,
        $FutureProvider<List<MessageTemplate>> {
  /// Get all message templates.
  MessageTemplatesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'messageTemplatesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$messageTemplatesHash();

  @$internal
  @override
  $FutureProviderElement<List<MessageTemplate>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<MessageTemplate>> create(Ref ref) {
    return messageTemplates(ref);
  }
}

String _$messageTemplatesHash() => r'e933e4f476b52842aab87e83fbb0cb4c3d94edd2';

/// Get message templates by type.

@ProviderFor(messageTemplatesByType)
final messageTemplatesByTypeProvider = MessageTemplatesByTypeFamily._();

/// Get message templates by type.

final class MessageTemplatesByTypeProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MessageTemplate>>,
          List<MessageTemplate>,
          FutureOr<List<MessageTemplate>>
        >
    with
        $FutureModifier<List<MessageTemplate>>,
        $FutureProvider<List<MessageTemplate>> {
  /// Get message templates by type.
  MessageTemplatesByTypeProvider._({
    required MessageTemplatesByTypeFamily super.from,
    required TemplateType super.argument,
  }) : super(
         retry: null,
         name: r'messageTemplatesByTypeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$messageTemplatesByTypeHash();

  @override
  String toString() {
    return r'messageTemplatesByTypeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<MessageTemplate>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<MessageTemplate>> create(Ref ref) {
    final argument = this.argument as TemplateType;
    return messageTemplatesByType(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MessageTemplatesByTypeProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$messageTemplatesByTypeHash() =>
    r'79b0d219c550f9ade5c64456085366209137ecf2';

/// Get message templates by type.

final class MessageTemplatesByTypeFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<MessageTemplate>>,
          TemplateType
        > {
  MessageTemplatesByTypeFamily._()
    : super(
        retry: null,
        name: r'messageTemplatesByTypeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get message templates by type.

  MessageTemplatesByTypeProvider call(TemplateType type) =>
      MessageTemplatesByTypeProvider._(argument: type, from: this);

  @override
  String toString() => r'messageTemplatesByTypeProvider';
}

/// Get audit logs for a bill.

@ProviderFor(auditLogsForBill)
final auditLogsForBillProvider = AuditLogsForBillFamily._();

/// Get audit logs for a bill.

final class AuditLogsForBillProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AuditLog>>,
          List<AuditLog>,
          FutureOr<List<AuditLog>>
        >
    with $FutureModifier<List<AuditLog>>, $FutureProvider<List<AuditLog>> {
  /// Get audit logs for a bill.
  AuditLogsForBillProvider._({
    required AuditLogsForBillFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'auditLogsForBillProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$auditLogsForBillHash();

  @override
  String toString() {
    return r'auditLogsForBillProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<AuditLog>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<AuditLog>> create(Ref ref) {
    final argument = this.argument as int;
    return auditLogsForBill(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AuditLogsForBillProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$auditLogsForBillHash() => r'cdc82884884abe7699981bf6ea1f3c913b9c1ae0';

/// Get audit logs for a bill.

final class AuditLogsForBillFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<AuditLog>>, int> {
  AuditLogsForBillFamily._()
    : super(
        retry: null,
        name: r'auditLogsForBillProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get audit logs for a bill.

  AuditLogsForBillProvider call(int billId) =>
      AuditLogsForBillProvider._(argument: billId, from: this);

  @override
  String toString() => r'auditLogsForBillProvider';
}

/// Get default message template for a type.

@ProviderFor(defaultTemplate)
final defaultTemplateProvider = DefaultTemplateFamily._();

/// Get default message template for a type.

final class DefaultTemplateProvider
    extends
        $FunctionalProvider<
          AsyncValue<MessageTemplate?>,
          MessageTemplate?,
          FutureOr<MessageTemplate?>
        >
    with $FutureModifier<MessageTemplate?>, $FutureProvider<MessageTemplate?> {
  /// Get default message template for a type.
  DefaultTemplateProvider._({
    required DefaultTemplateFamily super.from,
    required TemplateType super.argument,
  }) : super(
         retry: null,
         name: r'defaultTemplateProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$defaultTemplateHash();

  @override
  String toString() {
    return r'defaultTemplateProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<MessageTemplate?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MessageTemplate?> create(Ref ref) {
    final argument = this.argument as TemplateType;
    return defaultTemplate(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DefaultTemplateProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$defaultTemplateHash() => r'8d592664788b2bc46106a4a88e31c89ebd458bb8';

/// Get default message template for a type.

final class DefaultTemplateFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<MessageTemplate?>, TemplateType> {
  DefaultTemplateFamily._()
    : super(
        retry: null,
        name: r'defaultTemplateProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get default message template for a type.

  DefaultTemplateProvider call(TemplateType type) =>
      DefaultTemplateProvider._(argument: type, from: this);

  @override
  String toString() => r'defaultTemplateProvider';
}

/// Provider for TemplateService.

@ProviderFor(templateService)
final templateServiceProvider = TemplateServiceProvider._();

/// Provider for TemplateService.

final class TemplateServiceProvider
    extends
        $FunctionalProvider<TemplateService, TemplateService, TemplateService>
    with $Provider<TemplateService> {
  /// Provider for TemplateService.
  TemplateServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'templateServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$templateServiceHash();

  @$internal
  @override
  $ProviderElement<TemplateService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TemplateService create(Ref ref) {
    return templateService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TemplateService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TemplateService>(value),
    );
  }
}

String _$templateServiceHash() => r'6e667e81a46f403232acd5b8956373cd4f5f414d';

/// Ensures default templates exist. Call this during app initialization.
/// Returns true when complete.

@ProviderFor(ensureDefaultTemplates)
final ensureDefaultTemplatesProvider = EnsureDefaultTemplatesProvider._();

/// Ensures default templates exist. Call this during app initialization.
/// Returns true when complete.

final class EnsureDefaultTemplatesProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Ensures default templates exist. Call this during app initialization.
  /// Returns true when complete.
  EnsureDefaultTemplatesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ensureDefaultTemplatesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ensureDefaultTemplatesHash();

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    return ensureDefaultTemplates(ref);
  }
}

String _$ensureDefaultTemplatesHash() =>
    r'f3d35b837cadf965db80a18792dc3740d829dab8';

/// Selected Financial Year for Reports

@ProviderFor(ReportsFinancialYear)
final reportsFinancialYearProvider = ReportsFinancialYearProvider._();

/// Selected Financial Year for Reports
final class ReportsFinancialYearProvider
    extends $NotifierProvider<ReportsFinancialYear, int> {
  /// Selected Financial Year for Reports
  ReportsFinancialYearProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reportsFinancialYearProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reportsFinancialYearHash();

  @$internal
  @override
  ReportsFinancialYear create() => ReportsFinancialYear();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$reportsFinancialYearHash() =>
    r'93b612159a6a33099522cea946cf0fb21346b5c1';

/// Selected Financial Year for Reports

abstract class _$ReportsFinancialYear extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Bills filtered by the Selected Financial Year

@ProviderFor(billsByFinancialYear)
final billsByFinancialYearProvider = BillsByFinancialYearProvider._();

/// Bills filtered by the Selected Financial Year

final class BillsByFinancialYearProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Bill>>,
          List<Bill>,
          FutureOr<List<Bill>>
        >
    with $FutureModifier<List<Bill>>, $FutureProvider<List<Bill>> {
  /// Bills filtered by the Selected Financial Year
  BillsByFinancialYearProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billsByFinancialYearProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billsByFinancialYearHash();

  @$internal
  @override
  $FutureProviderElement<List<Bill>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Bill>> create(Ref ref) {
    return billsByFinancialYear(ref);
  }
}

String _$billsByFinancialYearHash() =>
    r'5809ab4cde3c0d0d721b9a16b7476f0ea3240954';

/// Aggregated Financial metrics by Financial Year

@ProviderFor(yearlyFinancials)
final yearlyFinancialsProvider = YearlyFinancialsProvider._();

/// Aggregated Financial metrics by Financial Year

final class YearlyFinancialsProvider
    extends
        $FunctionalProvider<
          AsyncValue<YearlyFinancialSummary>,
          YearlyFinancialSummary,
          FutureOr<YearlyFinancialSummary>
        >
    with
        $FutureModifier<YearlyFinancialSummary>,
        $FutureProvider<YearlyFinancialSummary> {
  /// Aggregated Financial metrics by Financial Year
  YearlyFinancialsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'yearlyFinancialsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$yearlyFinancialsHash();

  @$internal
  @override
  $FutureProviderElement<YearlyFinancialSummary> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<YearlyFinancialSummary> create(Ref ref) {
    return yearlyFinancials(ref);
  }
}

String _$yearlyFinancialsHash() => r'f8fb97fa2a086a51a335448af1d3d09f10c18609';
