// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tenant_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Watch all tenants (auto-updates when data changes).

@ProviderFor(tenantsStream)
final tenantsStreamProvider = TenantsStreamFamily._();

/// Watch all tenants (auto-updates when data changes).

final class TenantsStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Tenant>>,
          List<Tenant>,
          Stream<List<Tenant>>
        >
    with $FutureModifier<List<Tenant>>, $StreamProvider<List<Tenant>> {
  /// Watch all tenants (auto-updates when data changes).
  TenantsStreamProvider._({
    required TenantsStreamFamily super.from,
    required bool super.argument,
  }) : super(
         retry: null,
         name: r'tenantsStreamProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tenantsStreamHash();

  @override
  String toString() {
    return r'tenantsStreamProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Tenant>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Tenant>> create(Ref ref) {
    final argument = this.argument as bool;
    return tenantsStream(ref, includeArchived: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TenantsStreamProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tenantsStreamHash() => r'82316b6be462e70fb62b1588f8cf2ad51ae2a4a1';

/// Watch all tenants (auto-updates when data changes).

final class TenantsStreamFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Tenant>>, bool> {
  TenantsStreamFamily._()
    : super(
        retry: null,
        name: r'tenantsStreamProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Watch all tenants (auto-updates when data changes).

  TenantsStreamProvider call({bool includeArchived = false}) =>
      TenantsStreamProvider._(argument: includeArchived, from: this);

  @override
  String toString() => r'tenantsStreamProvider';
}

/// Get all tenants (future).

@ProviderFor(tenants)
final tenantsProvider = TenantsFamily._();

/// Get all tenants (future).

final class TenantsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Tenant>>,
          List<Tenant>,
          FutureOr<List<Tenant>>
        >
    with $FutureModifier<List<Tenant>>, $FutureProvider<List<Tenant>> {
  /// Get all tenants (future).
  TenantsProvider._({
    required TenantsFamily super.from,
    required bool super.argument,
  }) : super(
         retry: null,
         name: r'tenantsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tenantsHash();

  @override
  String toString() {
    return r'tenantsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Tenant>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Tenant>> create(Ref ref) {
    final argument = this.argument as bool;
    return tenants(ref, includeArchived: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TenantsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tenantsHash() => r'3d0db37d3a8defffcb2de29ec7bcc47726f88ae0';

/// Get all tenants (future).

final class TenantsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Tenant>>, bool> {
  TenantsFamily._()
    : super(
        retry: null,
        name: r'tenantsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get all tenants (future).

  TenantsProvider call({bool includeArchived = false}) =>
      TenantsProvider._(argument: includeArchived, from: this);

  @override
  String toString() => r'tenantsProvider';
}

/// Get a single tenant by ID.
/// This provider auto-refreshes when tenantsStream emits new data.

@ProviderFor(tenant)
final tenantProvider = TenantFamily._();

/// Get a single tenant by ID.
/// This provider auto-refreshes when tenantsStream emits new data.

final class TenantProvider
    extends $FunctionalProvider<AsyncValue<Tenant?>, Tenant?, FutureOr<Tenant?>>
    with $FutureModifier<Tenant?>, $FutureProvider<Tenant?> {
  /// Get a single tenant by ID.
  /// This provider auto-refreshes when tenantsStream emits new data.
  TenantProvider._({
    required TenantFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'tenantProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tenantHash();

  @override
  String toString() {
    return r'tenantProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Tenant?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Tenant?> create(Ref ref) {
    final argument = this.argument as int;
    return tenant(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TenantProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tenantHash() => r'6ec4dd88edfb1edbf148ef7ae7a27ec357503db1';

/// Get a single tenant by ID.
/// This provider auto-refreshes when tenantsStream emits new data.

final class TenantFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Tenant?>, int> {
  TenantFamily._()
    : super(
        retry: null,
        name: r'tenantProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get a single tenant by ID.
  /// This provider auto-refreshes when tenantsStream emits new data.

  TenantProvider call(int id) => TenantProvider._(argument: id, from: this);

  @override
  String toString() => r'tenantProvider';
}

/// Search tenants.

@ProviderFor(searchTenants)
final searchTenantsProvider = SearchTenantsFamily._();

/// Search tenants.

final class SearchTenantsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Tenant>>,
          List<Tenant>,
          FutureOr<List<Tenant>>
        >
    with $FutureModifier<List<Tenant>>, $FutureProvider<List<Tenant>> {
  /// Search tenants.
  SearchTenantsProvider._({
    required SearchTenantsFamily super.from,
    required (String, {bool includeArchived}) super.argument,
  }) : super(
         retry: null,
         name: r'searchTenantsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$searchTenantsHash();

  @override
  String toString() {
    return r'searchTenantsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<Tenant>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Tenant>> create(Ref ref) {
    final argument = this.argument as (String, {bool includeArchived});
    return searchTenants(
      ref,
      argument.$1,
      includeArchived: argument.includeArchived,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SearchTenantsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$searchTenantsHash() => r'063d1763eae59c28d6c73388c039ca8da62f5261';

/// Search tenants.

final class SearchTenantsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<Tenant>>,
          (String, {bool includeArchived})
        > {
  SearchTenantsFamily._()
    : super(
        retry: null,
        name: r'searchTenantsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Search tenants.

  SearchTenantsProvider call(String query, {bool includeArchived = false}) =>
      SearchTenantsProvider._(
        argument: (query, includeArchived: includeArchived),
        from: this,
      );

  @override
  String toString() => r'searchTenantsProvider';
}

/// Get custom fields for a tenant.
/// This auto-refreshes when tenants change.

@ProviderFor(customFieldsForTenant)
final customFieldsForTenantProvider = CustomFieldsForTenantFamily._();

/// Get custom fields for a tenant.
/// This auto-refreshes when tenants change.

final class CustomFieldsForTenantProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CustomField>>,
          List<CustomField>,
          FutureOr<List<CustomField>>
        >
    with
        $FutureModifier<List<CustomField>>,
        $FutureProvider<List<CustomField>> {
  /// Get custom fields for a tenant.
  /// This auto-refreshes when tenants change.
  CustomFieldsForTenantProvider._({
    required CustomFieldsForTenantFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'customFieldsForTenantProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$customFieldsForTenantHash();

  @override
  String toString() {
    return r'customFieldsForTenantProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CustomField>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CustomField>> create(Ref ref) {
    final argument = this.argument as int;
    return customFieldsForTenant(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CustomFieldsForTenantProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$customFieldsForTenantHash() =>
    r'f7f33b686ed2aacb5ce3daeeac9ab100e162f061';

/// Get custom fields for a tenant.
/// This auto-refreshes when tenants change.

final class CustomFieldsForTenantFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<CustomField>>, int> {
  CustomFieldsForTenantFamily._()
    : super(
        retry: null,
        name: r'customFieldsForTenantProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get custom fields for a tenant.
  /// This auto-refreshes when tenants change.

  CustomFieldsForTenantProvider call(int tenantId) =>
      CustomFieldsForTenantProvider._(argument: tenantId, from: this);

  @override
  String toString() => r'customFieldsForTenantProvider';
}

/// Watch active occupancies (auto-updates when data changes).

@ProviderFor(activeOccupanciesStream)
final activeOccupanciesStreamProvider = ActiveOccupanciesStreamProvider._();

/// Watch active occupancies (auto-updates when data changes).

final class ActiveOccupanciesStreamProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Occupancy>>,
          List<Occupancy>,
          Stream<List<Occupancy>>
        >
    with $FutureModifier<List<Occupancy>>, $StreamProvider<List<Occupancy>> {
  /// Watch active occupancies (auto-updates when data changes).
  ActiveOccupanciesStreamProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeOccupanciesStreamProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeOccupanciesStreamHash();

  @$internal
  @override
  $StreamProviderElement<List<Occupancy>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Occupancy>> create(Ref ref) {
    return activeOccupanciesStream(ref);
  }
}

String _$activeOccupanciesStreamHash() =>
    r'fef19a0f82cc6dc455463c3a9e93266603fa4b82';

/// Get active occupancies.

@ProviderFor(activeOccupancies)
final activeOccupanciesProvider = ActiveOccupanciesProvider._();

/// Get active occupancies.

final class ActiveOccupanciesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Occupancy>>,
          List<Occupancy>,
          FutureOr<List<Occupancy>>
        >
    with $FutureModifier<List<Occupancy>>, $FutureProvider<List<Occupancy>> {
  /// Get active occupancies.
  ActiveOccupanciesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeOccupanciesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeOccupanciesHash();

  @$internal
  @override
  $FutureProviderElement<List<Occupancy>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Occupancy>> create(Ref ref) {
    return activeOccupancies(ref);
  }
}

String _$activeOccupanciesHash() => r'd2828b272449a2a7de18b130a972e6aff3c5cbe1';

@ProviderFor(tenantOccupancyHistory)
final tenantOccupancyHistoryProvider = TenantOccupancyHistoryFamily._();

final class TenantOccupancyHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Occupancy>>,
          List<Occupancy>,
          FutureOr<List<Occupancy>>
        >
    with $FutureModifier<List<Occupancy>>, $FutureProvider<List<Occupancy>> {
  TenantOccupancyHistoryProvider._({
    required TenantOccupancyHistoryFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'tenantOccupancyHistoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tenantOccupancyHistoryHash();

  @override
  String toString() {
    return r'tenantOccupancyHistoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Occupancy>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Occupancy>> create(Ref ref) {
    final argument = this.argument as int;
    return tenantOccupancyHistory(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TenantOccupancyHistoryProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tenantOccupancyHistoryHash() =>
    r'337d703520f192eb55b7ef39058f8d269595db5b';

final class TenantOccupancyHistoryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Occupancy>>, int> {
  TenantOccupancyHistoryFamily._()
    : super(
        retry: null,
        name: r'tenantOccupancyHistoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TenantOccupancyHistoryProvider call(int tenantId) =>
      TenantOccupancyHistoryProvider._(argument: tenantId, from: this);

  @override
  String toString() => r'tenantOccupancyHistoryProvider';
}

@ProviderFor(tenantDocuments)
final tenantDocumentsProvider = TenantDocumentsFamily._();

final class TenantDocumentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Document>>,
          List<Document>,
          FutureOr<List<Document>>
        >
    with $FutureModifier<List<Document>>, $FutureProvider<List<Document>> {
  TenantDocumentsProvider._({
    required TenantDocumentsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'tenantDocumentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tenantDocumentsHash();

  @override
  String toString() {
    return r'tenantDocumentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Document>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Document>> create(Ref ref) {
    final argument = this.argument as int;
    return tenantDocuments(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TenantDocumentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tenantDocumentsHash() => r'92d4841f8b76a6e83c7c11bfe84bb874116dce7d';

final class TenantDocumentsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Document>>, int> {
  TenantDocumentsFamily._()
    : super(
        retry: null,
        name: r'tenantDocumentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TenantDocumentsProvider call(int tenantId) =>
      TenantDocumentsProvider._(argument: tenantId, from: this);

  @override
  String toString() => r'tenantDocumentsProvider';
}

/// Get active occupancy for a room.
/// This provider auto-refreshes when occupancy data changes.

@ProviderFor(occupancyForRoom)
final occupancyForRoomProvider = OccupancyForRoomFamily._();

/// Get active occupancy for a room.
/// This provider auto-refreshes when occupancy data changes.

final class OccupancyForRoomProvider
    extends
        $FunctionalProvider<
          AsyncValue<Occupancy?>,
          Occupancy?,
          FutureOr<Occupancy?>
        >
    with $FutureModifier<Occupancy?>, $FutureProvider<Occupancy?> {
  /// Get active occupancy for a room.
  /// This provider auto-refreshes when occupancy data changes.
  OccupancyForRoomProvider._({
    required OccupancyForRoomFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'occupancyForRoomProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$occupancyForRoomHash();

  @override
  String toString() {
    return r'occupancyForRoomProvider'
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
    return occupancyForRoom(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is OccupancyForRoomProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$occupancyForRoomHash() => r'7d8a62a588739284a43b49cebb82aad33fe9b28f';

/// Get active occupancy for a room.
/// This provider auto-refreshes when occupancy data changes.

final class OccupancyForRoomFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Occupancy?>, int> {
  OccupancyForRoomFamily._()
    : super(
        retry: null,
        name: r'occupancyForRoomProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get active occupancy for a room.
  /// This provider auto-refreshes when occupancy data changes.

  OccupancyForRoomProvider call(int roomId) =>
      OccupancyForRoomProvider._(argument: roomId, from: this);

  @override
  String toString() => r'occupancyForRoomProvider';
}

/// Get tenant for a room.
/// This provider auto-refreshes when tenant data changes.

@ProviderFor(tenantForRoom)
final tenantForRoomProvider = TenantForRoomFamily._();

/// Get tenant for a room.
/// This provider auto-refreshes when tenant data changes.

final class TenantForRoomProvider
    extends $FunctionalProvider<AsyncValue<Tenant?>, Tenant?, FutureOr<Tenant?>>
    with $FutureModifier<Tenant?>, $FutureProvider<Tenant?> {
  /// Get tenant for a room.
  /// This provider auto-refreshes when tenant data changes.
  TenantForRoomProvider._({
    required TenantForRoomFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'tenantForRoomProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tenantForRoomHash();

  @override
  String toString() {
    return r'tenantForRoomProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Tenant?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Tenant?> create(Ref ref) {
    final argument = this.argument as int;
    return tenantForRoom(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TenantForRoomProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tenantForRoomHash() => r'8821feb2110a7b2376d5995ffa7a78345174b892';

/// Get tenant for a room.
/// This provider auto-refreshes when tenant data changes.

final class TenantForRoomFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Tenant?>, int> {
  TenantForRoomFamily._()
    : super(
        retry: null,
        name: r'tenantForRoomProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get tenant for a room.
  /// This provider auto-refreshes when tenant data changes.

  TenantForRoomProvider call(int roomId) =>
      TenantForRoomProvider._(argument: roomId, from: this);

  @override
  String toString() => r'tenantForRoomProvider';
}

/// Stream of family members for a tenant's current active occupancy.

@ProviderFor(familyMembersForTenant)
final familyMembersForTenantProvider = FamilyMembersForTenantFamily._();

/// Stream of family members for a tenant's current active occupancy.

final class FamilyMembersForTenantProvider
    extends
        $FunctionalProvider<
          AsyncValue<FamilyMemberEntityList>,
          FamilyMemberEntityList,
          Stream<FamilyMemberEntityList>
        >
    with
        $FutureModifier<FamilyMemberEntityList>,
        $StreamProvider<FamilyMemberEntityList> {
  /// Stream of family members for a tenant's current active occupancy.
  FamilyMembersForTenantProvider._({
    required FamilyMembersForTenantFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'familyMembersForTenantProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$familyMembersForTenantHash();

  @override
  String toString() {
    return r'familyMembersForTenantProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<FamilyMemberEntityList> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<FamilyMemberEntityList> create(Ref ref) {
    final argument = this.argument as int;
    return familyMembersForTenant(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FamilyMembersForTenantProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$familyMembersForTenantHash() =>
    r'99a39c27f0c9c917ae3dd6bbddb2d079bba7310c';

/// Stream of family members for a tenant's current active occupancy.

final class FamilyMembersForTenantFamily extends $Family
    with $FunctionalFamilyOverride<Stream<FamilyMemberEntityList>, int> {
  FamilyMembersForTenantFamily._()
    : super(
        retry: null,
        name: r'familyMembersForTenantProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Stream of family members for a tenant's current active occupancy.

  FamilyMembersForTenantProvider call(int tenantId) =>
      FamilyMembersForTenantProvider._(argument: tenantId, from: this);

  @override
  String toString() => r'familyMembersForTenantProvider';
}

/// Stream of family members for a specific occupancy.
/// This is the primary way to get family members in the occupancy-centric architecture.

@ProviderFor(familyMembersForOccupancy)
final familyMembersForOccupancyProvider = FamilyMembersForOccupancyFamily._();

/// Stream of family members for a specific occupancy.
/// This is the primary way to get family members in the occupancy-centric architecture.

final class FamilyMembersForOccupancyProvider
    extends
        $FunctionalProvider<
          AsyncValue<FamilyMemberEntityList>,
          FamilyMemberEntityList,
          Stream<FamilyMemberEntityList>
        >
    with
        $FutureModifier<FamilyMemberEntityList>,
        $StreamProvider<FamilyMemberEntityList> {
  /// Stream of family members for a specific occupancy.
  /// This is the primary way to get family members in the occupancy-centric architecture.
  FamilyMembersForOccupancyProvider._({
    required FamilyMembersForOccupancyFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'familyMembersForOccupancyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$familyMembersForOccupancyHash();

  @override
  String toString() {
    return r'familyMembersForOccupancyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<FamilyMemberEntityList> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<FamilyMemberEntityList> create(Ref ref) {
    final argument = this.argument as int;
    return familyMembersForOccupancy(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FamilyMembersForOccupancyProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$familyMembersForOccupancyHash() =>
    r'6ddbade005eae4b3a3d6bd09dc4ff6ffc8afa53e';

/// Stream of family members for a specific occupancy.
/// This is the primary way to get family members in the occupancy-centric architecture.

final class FamilyMembersForOccupancyFamily extends $Family
    with $FunctionalFamilyOverride<Stream<FamilyMemberEntityList>, int> {
  FamilyMembersForOccupancyFamily._()
    : super(
        retry: null,
        name: r'familyMembersForOccupancyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Stream of family members for a specific occupancy.
  /// This is the primary way to get family members in the occupancy-centric architecture.

  FamilyMembersForOccupancyProvider call(int occupancyId) =>
      FamilyMembersForOccupancyProvider._(argument: occupancyId, from: this);

  @override
  String toString() => r'familyMembersForOccupancyProvider';
}

/// Family members across ALL of a tenant's occupancies (past and present),
/// deduplicated by name+relationship+phone. Used by the move-in sheet to
/// carry returning family members into a new occupancy: a tenant who is not
/// currently occupying has no active occupancy, so members can only come
/// from history.

@ProviderFor(familyMemberHistoryForTenant)
final familyMemberHistoryForTenantProvider =
    FamilyMemberHistoryForTenantFamily._();

/// Family members across ALL of a tenant's occupancies (past and present),
/// deduplicated by name+relationship+phone. Used by the move-in sheet to
/// carry returning family members into a new occupancy: a tenant who is not
/// currently occupying has no active occupancy, so members can only come
/// from history.

final class FamilyMemberHistoryForTenantProvider
    extends
        $FunctionalProvider<
          AsyncValue<FamilyMemberEntityList>,
          FamilyMemberEntityList,
          FutureOr<FamilyMemberEntityList>
        >
    with
        $FutureModifier<FamilyMemberEntityList>,
        $FutureProvider<FamilyMemberEntityList> {
  /// Family members across ALL of a tenant's occupancies (past and present),
  /// deduplicated by name+relationship+phone. Used by the move-in sheet to
  /// carry returning family members into a new occupancy: a tenant who is not
  /// currently occupying has no active occupancy, so members can only come
  /// from history.
  FamilyMemberHistoryForTenantProvider._({
    required FamilyMemberHistoryForTenantFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'familyMemberHistoryForTenantProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$familyMemberHistoryForTenantHash();

  @override
  String toString() {
    return r'familyMemberHistoryForTenantProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<FamilyMemberEntityList> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FamilyMemberEntityList> create(Ref ref) {
    final argument = this.argument as int;
    return familyMemberHistoryForTenant(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FamilyMemberHistoryForTenantProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$familyMemberHistoryForTenantHash() =>
    r'05062a4cf313c0b7d32429c75b30a036fd7fe11b';

/// Family members across ALL of a tenant's occupancies (past and present),
/// deduplicated by name+relationship+phone. Used by the move-in sheet to
/// carry returning family members into a new occupancy: a tenant who is not
/// currently occupying has no active occupancy, so members can only come
/// from history.

final class FamilyMemberHistoryForTenantFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<FamilyMemberEntityList>, int> {
  FamilyMemberHistoryForTenantFamily._()
    : super(
        retry: null,
        name: r'familyMemberHistoryForTenantProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Family members across ALL of a tenant's occupancies (past and present),
  /// deduplicated by name+relationship+phone. Used by the move-in sheet to
  /// carry returning family members into a new occupancy: a tenant who is not
  /// currently occupying has no active occupancy, so members can only come
  /// from history.

  FamilyMemberHistoryForTenantProvider call(int tenantId) =>
      FamilyMemberHistoryForTenantProvider._(argument: tenantId, from: this);

  @override
  String toString() => r'familyMemberHistoryForTenantProvider';
}

/// Get all occupancies (history) for a tenant.

@ProviderFor(occupanciesForTenant)
final occupanciesForTenantProvider = OccupanciesForTenantFamily._();

/// Get all occupancies (history) for a tenant.

final class OccupanciesForTenantProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Occupancy>>,
          List<Occupancy>,
          FutureOr<List<Occupancy>>
        >
    with $FutureModifier<List<Occupancy>>, $FutureProvider<List<Occupancy>> {
  /// Get all occupancies (history) for a tenant.
  OccupanciesForTenantProvider._({
    required OccupanciesForTenantFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'occupanciesForTenantProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$occupanciesForTenantHash();

  @override
  String toString() {
    return r'occupanciesForTenantProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Occupancy>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Occupancy>> create(Ref ref) {
    final argument = this.argument as int;
    return occupanciesForTenant(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is OccupanciesForTenantProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$occupanciesForTenantHash() =>
    r'cc0913e5310a2e83c3db3a5968e4cafc4e1e348d';

/// Get all occupancies (history) for a tenant.

final class OccupanciesForTenantFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Occupancy>>, int> {
  OccupanciesForTenantFamily._()
    : super(
        retry: null,
        name: r'occupanciesForTenantProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Get all occupancies (history) for a tenant.

  OccupanciesForTenantProvider call(int tenantId) =>
      OccupanciesForTenantProvider._(argument: tenantId, from: this);

  @override
  String toString() => r'occupanciesForTenantProvider';
}

@ProviderFor(expiringAgreements)
final expiringAgreementsProvider = ExpiringAgreementsProvider._();

final class ExpiringAgreementsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AgreementExpirationStatus>>,
          List<AgreementExpirationStatus>,
          FutureOr<List<AgreementExpirationStatus>>
        >
    with
        $FutureModifier<List<AgreementExpirationStatus>>,
        $FutureProvider<List<AgreementExpirationStatus>> {
  ExpiringAgreementsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expiringAgreementsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expiringAgreementsHash();

  @$internal
  @override
  $FutureProviderElement<List<AgreementExpirationStatus>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<AgreementExpirationStatus>> create(Ref ref) {
    return expiringAgreements(ref);
  }
}

String _$expiringAgreementsHash() =>
    r'b370265278ea0430ce17e4dfafc6ff66b4b01bdf';
