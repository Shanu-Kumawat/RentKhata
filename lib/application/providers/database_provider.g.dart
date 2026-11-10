// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the main database instance.

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

/// Provides the main database instance.

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  /// Provides the main database instance.
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'448adad5717e7b1c0b3ca3ca7e03d0b2116237af';

/// Provides the LandlordDao.

@ProviderFor(landlordDao)
final landlordDaoProvider = LandlordDaoProvider._();

/// Provides the LandlordDao.

final class LandlordDaoProvider
    extends $FunctionalProvider<LandlordDao, LandlordDao, LandlordDao>
    with $Provider<LandlordDao> {
  /// Provides the LandlordDao.
  LandlordDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'landlordDaoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$landlordDaoHash();

  @$internal
  @override
  $ProviderElement<LandlordDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LandlordDao create(Ref ref) {
    return landlordDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LandlordDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LandlordDao>(value),
    );
  }
}

String _$landlordDaoHash() => r'3d1729b11c13863deec9217dfd8cd6b50e247b2a';

/// Provides the PropertyDao.

@ProviderFor(propertyDao)
final propertyDaoProvider = PropertyDaoProvider._();

/// Provides the PropertyDao.

final class PropertyDaoProvider
    extends $FunctionalProvider<PropertyDao, PropertyDao, PropertyDao>
    with $Provider<PropertyDao> {
  /// Provides the PropertyDao.
  PropertyDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'propertyDaoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$propertyDaoHash();

  @$internal
  @override
  $ProviderElement<PropertyDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PropertyDao create(Ref ref) {
    return propertyDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PropertyDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PropertyDao>(value),
    );
  }
}

String _$propertyDaoHash() => r'1976185007e00a0f2edcde80b645ed1c4bf99088';

/// Provides the TenantDao.

@ProviderFor(tenantDao)
final tenantDaoProvider = TenantDaoProvider._();

/// Provides the TenantDao.

final class TenantDaoProvider
    extends $FunctionalProvider<TenantDao, TenantDao, TenantDao>
    with $Provider<TenantDao> {
  /// Provides the TenantDao.
  TenantDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tenantDaoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tenantDaoHash();

  @$internal
  @override
  $ProviderElement<TenantDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TenantDao create(Ref ref) {
    return tenantDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TenantDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TenantDao>(value),
    );
  }
}

String _$tenantDaoHash() => r'fa0ab84eed8b51c512f327f4a1b46c6606b1a095';

/// Provides the BillingDao.

@ProviderFor(billingDao)
final billingDaoProvider = BillingDaoProvider._();

/// Provides the BillingDao.

final class BillingDaoProvider
    extends $FunctionalProvider<BillingDao, BillingDao, BillingDao>
    with $Provider<BillingDao> {
  /// Provides the BillingDao.
  BillingDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'billingDaoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$billingDaoHash();

  @$internal
  @override
  $ProviderElement<BillingDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BillingDao create(Ref ref) {
    return billingDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BillingDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BillingDao>(value),
    );
  }
}

String _$billingDaoHash() => r'53982fde99705ece7045d883adf84695da9fb858';
