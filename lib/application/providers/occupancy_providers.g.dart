// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'occupancy_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Get occupancy by ID with room and tenant info.

@ProviderFor(occupancy)
final occupancyProvider = OccupancyFamily._();

/// Get occupancy by ID with room and tenant info.

final class OccupancyProvider
    extends
        $FunctionalProvider<
          AsyncValue<Occupancy?>,
          Occupancy?,
          FutureOr<Occupancy?>
        >
    with $FutureModifier<Occupancy?>, $FutureProvider<Occupancy?> {
  /// Get occupancy by ID with room and tenant info.
  OccupancyProvider._({
    required OccupancyFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'occupancyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$occupancyHash();

  @override
  String toString() {
    return r'occupancyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Occupancy?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Occupancy?> create(Ref ref) {
    final argument = this.argument as int;
    return occupancy(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is OccupancyProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$occupancyHash() => r'd99f9306d01be1cde487d35d346a4020dd9049ef';

/// Get occupancy by ID with room and tenant info.

final class OccupancyFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Occupancy?>, int> {
  OccupancyFamily._()
    : super(
        retry: null,
        name: r'occupancyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get occupancy by ID with room and tenant info.

  OccupancyProvider call(int occupancyId) =>
      OccupancyProvider._(argument: occupancyId, from: this);

  @override
  String toString() => r'occupancyProvider';
}

/// Get complete occupancy detail with all related data.

@ProviderFor(occupancyDetail)
final occupancyDetailProvider = OccupancyDetailFamily._();

/// Get complete occupancy detail with all related data.

final class OccupancyDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<OccupancyDetail?>,
          OccupancyDetail?,
          FutureOr<OccupancyDetail?>
        >
    with $FutureModifier<OccupancyDetail?>, $FutureProvider<OccupancyDetail?> {
  /// Get complete occupancy detail with all related data.
  OccupancyDetailProvider._({
    required OccupancyDetailFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'occupancyDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$occupancyDetailHash();

  @override
  String toString() {
    return r'occupancyDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<OccupancyDetail?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<OccupancyDetail?> create(Ref ref) {
    final argument = this.argument as int;
    return occupancyDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is OccupancyDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$occupancyDetailHash() => r'e4333167ecb77a130eb344d1956bb3cfdfa31f9e';

/// Get complete occupancy detail with all related data.

final class OccupancyDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<OccupancyDetail?>, int> {
  OccupancyDetailFamily._()
    : super(
        retry: null,
        name: r'occupancyDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get complete occupancy detail with all related data.

  OccupancyDetailProvider call(int occupancyId) =>
      OccupancyDetailProvider._(argument: occupancyId, from: this);

  @override
  String toString() => r'occupancyDetailProvider';
}
