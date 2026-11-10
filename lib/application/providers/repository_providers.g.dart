// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repository_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the LandlordRepository.

@ProviderFor(landlordRepository)
final landlordRepositoryProvider = LandlordRepositoryProvider._();

/// Provides the LandlordRepository.

final class LandlordRepositoryProvider
    extends
        $FunctionalProvider<
          LandlordRepository,
          LandlordRepository,
          LandlordRepository
        >
    with $Provider<LandlordRepository> {
  /// Provides the LandlordRepository.
  LandlordRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'landlordRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$landlordRepositoryHash();

  @$internal
  @override
  $ProviderElement<LandlordRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LandlordRepository create(Ref ref) {
    return landlordRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LandlordRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LandlordRepository>(value),
    );
  }
}

String _$landlordRepositoryHash() =>
    r'c6d7548e4710a361b878547c34e3bf53ffa4cfc1';

/// Provides the PropertyRepository.

@ProviderFor(propertyRepository)
final propertyRepositoryProvider = PropertyRepositoryProvider._();

/// Provides the PropertyRepository.

final class PropertyRepositoryProvider
    extends
        $FunctionalProvider<
          PropertyRepository,
          PropertyRepository,
          PropertyRepository
        >
    with $Provider<PropertyRepository> {
  /// Provides the PropertyRepository.
  PropertyRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'propertyRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$propertyRepositoryHash();

  @$internal
  @override
  $ProviderElement<PropertyRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PropertyRepository create(Ref ref) {
    return propertyRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PropertyRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PropertyRepository>(value),
    );
  }
}

String _$propertyRepositoryHash() =>
    r'2bbf77900108e78442ffd46a0735df10dcb99072';

/// Provides the TenantRepository.

@ProviderFor(tenantRepository)
final tenantRepositoryProvider = TenantRepositoryProvider._();

/// Provides the TenantRepository.

final class TenantRepositoryProvider
    extends
        $FunctionalProvider<
          TenantRepository,
          TenantRepository,
          TenantRepository
        >
    with $Provider<TenantRepository> {
  /// Provides the TenantRepository.
  TenantRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tenantRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tenantRepositoryHash();

  @$internal
  @override
  $ProviderElement<TenantRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TenantRepository create(Ref ref) {
    return tenantRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TenantRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TenantRepository>(value),
    );
  }
}

String _$tenantRepositoryHash() => r'5fc252edee739ee4fa1dd194046e877f856325d3';

/// Provides the BillingRepository.

@ProviderFor(billingRepository)
final billingRepositoryProvider = BillingRepositoryProvider._();

/// Provides the BillingRepository.

final class BillingRepositoryProvider
    extends
        $FunctionalProvider<
          BillingRepository,
          BillingRepository,
          BillingRepository
        >
    with $Provider<BillingRepository> {
  /// Provides the BillingRepository.
  BillingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billingRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billingRepositoryHash();

  @$internal
  @override
  $ProviderElement<BillingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BillingRepository create(Ref ref) {
    return billingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BillingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BillingRepository>(value),
    );
  }
}

String _$billingRepositoryHash() => r'f2d2d121d960eaee7cfa7061aa60b230618549ae';

/// Provides the ExpenseRepository.

@ProviderFor(expenseRepository)
final expenseRepositoryProvider = ExpenseRepositoryProvider._();

/// Provides the ExpenseRepository.

final class ExpenseRepositoryProvider
    extends
        $FunctionalProvider<
          ExpenseRepository,
          ExpenseRepository,
          ExpenseRepository
        >
    with $Provider<ExpenseRepository> {
  /// Provides the ExpenseRepository.
  ExpenseRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expenseRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expenseRepositoryHash();

  @$internal
  @override
  $ProviderElement<ExpenseRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExpenseRepository create(Ref ref) {
    return expenseRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExpenseRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExpenseRepository>(value),
    );
  }
}

String _$expenseRepositoryHash() => r'1fd9570a1c5574d730c8ff439fe37869183bd328';
