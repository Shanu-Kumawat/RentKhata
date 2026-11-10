/// Tenant repository implementation.
library;

import 'package:drift/drift.dart';
import '../../domain/entities/tenant.dart';
import '../../domain/entities/occupancy.dart';
import '../../domain/repositories/tenant_repository.dart';
import '../database/app_database.dart';
import '../database/daos/tenant_dao.dart';
import '../database/daos/property_dao.dart';
import '../database/daos/document_dao.dart';
import '../../domain/entities/document.dart';

/// Implementation of [TenantRepository] using Drift database.
class TenantRepositoryImpl implements TenantRepository {
  final TenantDao _tenantDao;
  final PropertyDao _propertyDao;
  final DocumentDao _documentDao;

  TenantRepositoryImpl(this._tenantDao, this._propertyDao, this._documentDao);

  /// Convert tenant entity to domain model with current occupancy info
  Future<Tenant> _tenantToDomain(TenantEntity entity) async {
    final occupancies = await _tenantDao.getOccupanciesForTenant(entity.id);
    final activeOccupancy = occupancies.where((o) => o.isActive).firstOrNull;

    String? roomNumber;
    String? propertyName;

    if (activeOccupancy != null) {
      final room = await _propertyDao.getRoomById(activeOccupancy.roomId);
      roomNumber = room?.roomNumber;
      if (room != null) {
        final property = await _propertyDao.getPropertyById(room.propertyId);
        propertyName = property?.name;
      }
    }

    return Tenant(
      id: entity.id,
      name: entity.name,
      phone: entity.phone,
      aadharNumber: entity.aadharNumber,
      photoPath: entity.photoPath,
      isPoliceVerified: entity.isPoliceVerified,
      policeVerificationDocPath: entity.policeVerificationDocPath,
      createdAt: entity.createdAt,
      // New profile fields
      fatherName: entity.fatherName,
      age: entity.age,
      gender: entity.gender,
      secondaryPhone: entity.secondaryPhone,
      permanentAddressLine: entity.permanentAddressLine,
      permanentCity: entity.permanentCity,
      permanentState: entity.permanentState,
      permanentPincode: entity.permanentPincode,
      companyName: entity.companyName,
      officeAddress: entity.officeAddress,
      aadhaarFrontPhotoPath: entity.aadhaarFrontPhotoPath,
      aadhaarBackPhotoPath: entity.aadhaarBackPhotoPath,
      introducerName: entity.introducerName,
      introducerAddress: entity.introducerAddress,
      introducerPhone: entity.introducerPhone,
      // Denormalized fields
      currentRoomId: activeOccupancy?.roomId,
      currentRoomNumber: roomNumber,
      currentPropertyName: propertyName,
      isCurrentlyOccupying: activeOccupancy != null,
      isArchived: entity.isArchived,
    );
  }

  /// Convert occupancy entity to domain model
  Future<Occupancy> _occupancyToDomain(OccupancyEntity entity) async {
    final room = await _propertyDao.getRoomById(entity.roomId);
    final tenant = await _tenantDao.getTenantById(entity.tenantId);
    String? propertyName;

    if (room != null) {
      final property = await _propertyDao.getPropertyById(room.propertyId);
      propertyName = property?.name;
    }

    return Occupancy(
      id: entity.id,
      roomId: entity.roomId,
      tenantId: entity.tenantId,
      moveInDate: entity.moveInDate,
      moveOutDate: entity.moveOutDate,
      agreementEndDate: entity.agreementEndDate,
      agreedRent: entity.agreedRent,
      securityDeposit: entity.securityDeposit,
      isActive: entity.isActive,
      // Deposit info
      depositStatus: entity.depositStatus,
      depositReceivedDate: entity.depositReceivedDate,
      depositReturnedDate: entity.depositReturnedDate,
      depositReturnedAmount: entity.depositReturnedAmount,
      // Settlement info
      deductionAmount: entity.deductionAmount,
      deductionReason: entity.deductionReason,
      settlementNotes: entity.settlementNotes,
      isSettled: entity.isSettled,
      // Billing start date
      billingStartDate: entity.billingStartDate,
      roomNumber: room?.roomNumber,
      tenantName: tenant?.name,
      propertyName: propertyName,
    );
  }

  // ========== Tenant Operations ==========

  @override
  Future<List<Tenant>> getAllTenants({bool includeArchived = false}) async {
    final entities = await _tenantDao.getAllTenants(includeArchived: includeArchived);
    return Future.wait(entities.map(_tenantToDomain));
  }

  @override
  Stream<List<Tenant>> watchAllTenants({bool includeArchived = false}) {
    return _tenantDao.watchAllTenants(includeArchived: includeArchived).asyncMap(
      (entities) => Future.wait(entities.map(_tenantToDomain)),
    );
  }

  @override
  Future<Tenant?> getTenantById(int id) async {
    final entity = await _tenantDao.getTenantById(id);
    return entity != null ? _tenantToDomain(entity) : null;
  }

  @override
  Future<List<Tenant>> searchTenants(String query, {bool includeArchived = false}) async {
    final entities = await _tenantDao.searchTenants(query, includeArchived: includeArchived);
    return Future.wait(entities.map(_tenantToDomain));
  }

  @override
  Future<int> createTenant({
    required String name,
    String? phone,
    String? aadharNumber,
    String? photoPath,
    bool isPoliceVerified = false,
    String? policeVerificationDocPath,
    // Identity fields
    String? fatherName,
    int? age,
    String? gender,
    // Additional contact
    String? secondaryPhone,
    // Permanent address
    String? permanentAddressLine,
    String? permanentCity,
    String? permanentState,
    String? permanentPincode,
    // Work details
    String? companyName,
    String? officeAddress,
    // ID document photos
    String? aadhaarFrontPhotoPath,
    String? aadhaarBackPhotoPath,
    // Introducer/Reference
    String? introducerName,
    String? introducerAddress,
    String? introducerPhone,
  }) async {
    final tenant = TenantsCompanion(
      name: Value(name),
      phone: Value(phone),
      aadharNumber: Value(aadharNumber),
      photoPath: Value(photoPath),
      isPoliceVerified: Value(isPoliceVerified),
      policeVerificationDocPath: Value(policeVerificationDocPath),
      fatherName: Value(fatherName),
      age: Value(age),
      gender: Value(gender),
      secondaryPhone: Value(secondaryPhone),
      permanentAddressLine: Value(permanentAddressLine),
      permanentCity: Value(permanentCity),
      permanentState: Value(permanentState),
      permanentPincode: Value(permanentPincode),
      companyName: Value(companyName),
      officeAddress: Value(officeAddress),
      aadhaarFrontPhotoPath: Value(aadhaarFrontPhotoPath),
      aadhaarBackPhotoPath: Value(aadhaarBackPhotoPath),
      introducerName: Value(introducerName),
      introducerAddress: Value(introducerAddress),
      introducerPhone: Value(introducerPhone),
    );
    return _tenantDao.insertTenant(tenant);
  }

  @override
  Future<bool> updateTenant(Tenant tenant) async {
    final entity = TenantEntity(
      id: tenant.id,
      name: tenant.name,
      phone: tenant.phone,
      aadharNumber: tenant.aadharNumber,
      photoPath: tenant.photoPath,
      isPoliceVerified: tenant.isPoliceVerified,
      policeVerificationDocPath: tenant.policeVerificationDocPath,
      createdAt: tenant.createdAt,
      fatherName: tenant.fatherName,
      age: tenant.age,
      gender: tenant.gender,
      secondaryPhone: tenant.secondaryPhone,
      permanentAddressLine: tenant.permanentAddressLine,
      permanentCity: tenant.permanentCity,
      permanentState: tenant.permanentState,
      permanentPincode: tenant.permanentPincode,
      companyName: tenant.companyName,
      officeAddress: tenant.officeAddress,
      aadhaarFrontPhotoPath: tenant.aadhaarFrontPhotoPath,
      aadhaarBackPhotoPath: tenant.aadhaarBackPhotoPath,
      introducerName: tenant.introducerName,
      introducerAddress: tenant.introducerAddress,
      introducerPhone: tenant.introducerPhone,
      isArchived: tenant.isArchived,
    );
    return _tenantDao.updateTenant(entity);
  }

  @override
  Future<bool> deleteTenant(int id) async {
    final occupancies = await _tenantDao.getOccupanciesForTenant(id);
    if (occupancies.isNotEmpty) {
      throw StateError('Cannot delete a tenant who has rental history. Please archive them instead to keep your financial records intact.');
    }
    
    // Cascade delete custom fields and documents
    await _tenantDao.deleteCustomFieldsForTenant(id);
    final documents = await _documentDao.getDocumentsForTenant(id);
    for (final doc in documents) {
      await _documentDao.deleteDocument(doc.id);
    }

    final result = await _tenantDao.deleteTenant(id);
    return result > 0;
  }

  @override
  Future<bool> archiveTenant(int id, {bool isArchived = true}) async {
    if (isArchived) {
      final occupancies = await _tenantDao.getOccupanciesForTenant(id);
      final activeOccupancy = occupancies.where((o) => o.isActive).firstOrNull;
      if (activeOccupancy != null) {
        throw StateError('Cannot archive a tenant who is currently occupying a room. Move them out first.');
      }
    }
    final result = await _tenantDao.archiveTenant(id, isArchived: isArchived);
    return result > 0;
  }

  // ========== Custom Field Operations ==========

  @override
  Future<List<CustomField>> getCustomFieldsForTenant(int tenantId) async {
    final entities = await _tenantDao.getCustomFieldsForTenant(tenantId);
    return entities
        .map(
          (e) => CustomField(
            id: e.id,
            tenantId: e.tenantId,
            fieldName: e.fieldName,
            fieldValue: e.fieldValue,
          ),
        )
        .toList();
  }

  @override
  Future<int> addCustomField({
    required int tenantId,
    required String fieldName,
    required String fieldValue,
  }) async {
    final field = CustomFieldsCompanion(
      tenantId: Value(tenantId),
      fieldName: Value(fieldName),
      fieldValue: Value(fieldValue),
    );
    return _tenantDao.insertCustomField(field);
  }

  @override
  Future<bool> updateCustomField(CustomField field) async {
    final entity = CustomFieldEntity(
      id: field.id,
      tenantId: field.tenantId,
      fieldName: field.fieldName,
      fieldValue: field.fieldValue,
    );
    return _tenantDao.updateCustomField(entity);
  }

  @override
  Future<bool> deleteCustomField(int id) async {
    final result = await _tenantDao.deleteCustomField(id);
    return result > 0;
  }

  // ========== Occupancy Operations ==========

  @override
  Future<List<Occupancy>> getActiveOccupancies() async {
    final entities = await _tenantDao.getActiveOccupancies();
    return Future.wait(entities.map(_occupancyToDomain));
  }

  @override
  Stream<List<Occupancy>> watchActiveOccupancies() {
    return _tenantDao.watchActiveOccupancies().asyncMap(
      (entities) => Future.wait(entities.map(_occupancyToDomain)),
    );
  }

  @override
  Future<Occupancy?> getActiveOccupancyForRoom(int roomId) async {
    final entity = await _tenantDao.getActiveOccupancyForRoom(roomId);
    return entity != null ? _occupancyToDomain(entity) : null;
  }

  @override
  Future<Occupancy?> getOccupancyById(int id) async {
    // We can fetch from Dao if it exists, or just get all and filter
    // Since tenantDao doesn't have a direct getOccupancyById yet:

    // Instead of querying all active (which might miss completed occupancies), let's use the DB directly:
    final entity = await (_tenantDao.select(
      _tenantDao.occupancies,
    )..where((o) => o.id.equals(id))).getSingleOrNull();
    return entity != null ? _occupancyToDomain(entity) : null;
  }

  @override
  Future<List<Occupancy>> getOccupanciesForTenant(int tenantId) async {
    final entities = await _tenantDao.getOccupanciesForTenant(tenantId);
    return Future.wait(entities.map(_occupancyToDomain));
  }

  @override
  Future<int> createOccupancy({
    required int roomId,
    required int tenantId,
    required DateTime moveInDate,
    required double agreedRent,
    double securityDeposit = 0.0,
    DateTime? billingStartDate,
    DateTime? agreementEndDate,
  }) async {
    // Guard: a room can only have one active occupancy. Without this a
    // double move-in silently corrupts every downstream lookup
    // (getActiveOccupancyForRoom expects a single row).
    final existing = await _tenantDao.getActiveOccupancyForRoom(roomId);
    if (existing != null) {
      throw StateError(
        'Room $roomId already has an active occupancy (id ${existing.id}). '
        'End the current occupancy before moving in a new tenant.',
      );
    }

    final occupancy = OccupanciesCompanion(
      roomId: Value(roomId),
      tenantId: Value(tenantId),
      moveInDate: Value(moveInDate),
      agreedRent: Value(agreedRent),
      securityDeposit: Value(securityDeposit),
      isActive: const Value(true),
      billingStartDate: Value(billingStartDate),
      agreementEndDate: Value(agreementEndDate),
    );
    return _tenantDao.insertOccupancy(occupancy);
  }

  @override
  Future<bool> endOccupancy(
    int occupancyId,
    DateTime moveOutDate, {
    double deductionAmount = 0,
    String? deductionReason,
    String? settlementNotes,
    bool isSettled = false,
    double? depositReturnedAmount,
  }) async {
    return _tenantDao.endOccupancy(
      occupancyId,
      moveOutDate,
      deductionAmount: deductionAmount,
      deductionReason: deductionReason,
      settlementNotes: settlementNotes,
      isSettled: isSettled,
      depositReturnedAmount: depositReturnedAmount,
    );
  }

  @override
  Future<Tenant?> getTenantByRoom(int roomId) async {
    final entity = await _tenantDao.getTenantByRoom(roomId);
    return entity != null ? _tenantToDomain(entity) : null;
  }

  @override
  Future<bool> updateBillingStartDate(int occupancyId, DateTime date) {
    return _tenantDao.updateBillingStartDate(occupancyId, date);
  }

  // ========== Document Operations ==========

  @override
  Future<List<Document>> getDocumentsForTenant(int tenantId) {
    return _documentDao.getDocumentsForTenant(tenantId);
  }

  @override
  Future<int> addDocument({
    required int tenantId,
    required String title,
    required String filePath,
    String? fileType,
  }) {
    final doc = DocumentsCompanion(
      tenantId: Value(tenantId),
      title: Value(title),
      filePath: Value(filePath),
      fileType: Value(fileType),
      createdAt: Value(DateTime.now()),
    );
    return _documentDao.insertDocument(doc);
  }

  @override
  Future<bool> deleteDocument(int id) async {
    final result = await _documentDao.deleteDocument(id);
    return result > 0;
  }
}
