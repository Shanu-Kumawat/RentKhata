/// Occupancy-related providers.
library;

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/occupancy.dart';
import '../../domain/entities/bill.dart';
import '../../data/database/app_database.dart';

import 'database_provider.dart';
import 'tenant_providers.dart';
import 'billing_providers.dart';

part 'occupancy_providers.g.dart';

/// Complete occupancy detail with all related data.
class OccupancyDetail {
  final Occupancy occupancy;
  final List<Bill> bills;
  final List<FamilyMemberEntity> familyMembers;
  final double totalBilled;
  final double totalPaid;
  final double totalPending;

  /// Most recent payment date per bill id — the real "paid on" date
  /// (bill.dueDate is the due date, not when it was actually settled).
  final Map<int, DateTime> lastPaymentDateByBillId;

  const OccupancyDetail({
    required this.occupancy,
    required this.bills,
    required this.familyMembers,
    required this.totalBilled,
    required this.totalPaid,
    required this.totalPending,
    this.lastPaymentDateByBillId = const {},
  });
}

/// Get occupancy by ID with room and tenant info.
@riverpod
Future<Occupancy?> occupancy(Ref ref, int occupancyId) async {
  // Watch tenants stream to auto-update when occupancy, tenant, or property data changes
  await ref.watch(tenantsStreamProvider().future);

  final db = ref.watch(appDatabaseProvider);
  final entity = await db.tenantDao.getOccupancyById(occupancyId);
  if (entity == null) return null;

  // Get additional info
  final room = await db.propertyDao.getRoomById(entity.roomId);
  final tenant = await db.tenantDao.getTenantById(entity.tenantId);
  String? propertyName;
  if (room != null) {
    final property = await db.propertyDao.getPropertyById(room.propertyId);
    propertyName = property?.name;
  }

  return Occupancy(
    id: entity.id,
    roomId: entity.roomId,
    tenantId: entity.tenantId,
    moveInDate: entity.moveInDate,
    moveOutDate: entity.moveOutDate,
    agreedRent: entity.agreedRent,
    securityDeposit: entity.securityDeposit,
    isActive: entity.isActive,
    depositStatus: entity.depositStatus,
    depositReceivedDate: entity.depositReceivedDate,
    depositReturnedDate: entity.depositReturnedDate,
    depositReturnedAmount: entity.depositReturnedAmount,
    billingStartDate: entity.billingStartDate,
    deductionAmount: entity.deductionAmount,
    deductionReason: entity.deductionReason,
    settlementNotes: entity.settlementNotes,
    isSettled: entity.isSettled,
    roomNumber: room?.roomNumber,
    tenantName: tenant?.name,
    propertyName: propertyName,
  );
}

/// Get complete occupancy detail with all related data.
@riverpod
Future<OccupancyDetail?> occupancyDetail(Ref ref, int occupancyId) async {
  final occ = await ref.watch(occupancyProvider(occupancyId).future);
  if (occ == null) return null;

  final db = ref.watch(appDatabaseProvider);


  // Watch bills stream to auto-refresh bills and totals when payments happen
  // Using .future ensures we wait for the first value and reuse the stream's result
  final bills = await ref.watch(billsForOccupancyStreamProvider(occupancyId).future);

  // Get family members for this occupancy
  final familyMembers = await db.tenantDao.getFamilyMembersForOccupancy(
    occupancyId,
  );

  // Calculate totals
  double totalBilled = 0;
  double totalPaid = 0;
  final lastPaymentDateByBillId = <int, DateTime>{};
  for (final bill in bills) {
    if (bill.status == BillStatus.voided) continue;
    totalBilled += bill.amount;
    totalPaid += bill.paidAmount;

    // Resolve the real payment date for settled bills.
    if (bill.paidAmount > 0) {
      final payments = await db.billingDao.getPaymentsForBill(bill.id);
      if (payments.isNotEmpty) {
        lastPaymentDateByBillId[bill.id] = payments
            .map((p) => p.paymentDate)
            .reduce((a, b) => a.isAfter(b) ? a : b);
      }
    }
  }

  return OccupancyDetail(
    occupancy: occ,
    bills: bills,
    familyMembers: familyMembers,
    totalBilled: totalBilled,
    totalPaid: totalPaid,
    totalPending: totalBilled - totalPaid,
    lastPaymentDateByBillId: lastPaymentDateByBillId,
  );
}
