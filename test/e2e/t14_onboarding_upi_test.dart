/// T14 — Onboarding landlord profile + progressive UPI QR invoice flow.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/domain/entities/bill.dart';

import 'harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
  });
  tearDown(() async => app.stop());

  group('T14: onboarding landlord profile & progressive UPI QR', () {
    test(
      'onboarding saves landlord name with null UPI/phone; adding UPI later '
      'preserves name and embeds QR in regenerated invoice PDF',
      () async {
        // Step 3 of onboarding: landlord enters property + optional name only
        final propertyId = await app.propertyRepo.createProperty(
          name: 'Green Valley PG',
        );
        await app.landlordRepo.upsertLandlord(
          name: 'Rajesh Sharma',
          upiId: null,
          phone: null,
        );

        final initial = await app.landlordRepo.getLandlord();
        expect(initial, isNotNull);
        expect(initial!.name, 'Rajesh Sharma');
        expect(initial.upiId, isNull);
        expect(initial.phone, isNull);

        // Create room, tenant, occupancy, and first bill
        final roomId = await app.propertyRepo.createRoom(
          propertyId: propertyId,
          roomNumber: '101',
          baseRent: 10000,
        );
        final tenantId = await app.tenantRepo.createTenant(name: 'Amit Verma');
        final occupancyId = await app.tenantRepo.createOccupancy(
          roomId: roomId,
          tenantId: tenantId,
          moveInDate: DateTime(2026, 1, 1),
          agreedRent: 10000,
        );
        final billId = await app.billingRepo.createBill(
          occupancyId: occupancyId,
          billType: BillType.rent,
          billingMonth: 1,
          billingYear: 2026,
          amount: 10000,
        );
        final bill = (await app.billingRepo.getBillById(billId))!;

        // First PDF preview generated without UPI ID
        final pdfWithoutUpi = await app.invoicePdfService.generateInvoice(
          bill: bill,
          landlordName: initial.name,
          landlordPhone: initial.phone ?? '',
          landlordUpiId: initial.upiId,
        );
        final sizeWithoutUpi = await pdfWithoutUpi.length();
        expect(sizeWithoutUpi, greaterThan(1000));

        // Landlord taps "Add UPI ID" from the first-time PDF tip banner
        await app.landlordRepo.upsertLandlord(
          name: initial.name,
          upiId: 'rajesh@okaxis',
          phone: initial.phone,
          photoPath: initial.photoPath,
        );

        final updated = await app.landlordRepo.getLandlord();
        expect(updated!.name, 'Rajesh Sharma');
        expect(updated.upiId, 'rajesh@okaxis');

        // Must update the single landlord row in place, never insert duplicates
        final rowCount = await app.db
            .customSelect('SELECT COUNT(*) AS c FROM landlords')
            .getSingle();
        expect(rowCount.data['c'], 1);

        // Regenerated PDF now embeds the UPI QR code (strictly larger)
        final pdfWithUpi = await app.invoicePdfService.generateInvoice(
          bill: bill,
          landlordName: updated.name,
          landlordPhone: updated.phone ?? '',
          landlordUpiId: updated.upiId,
        );
        final sizeWithUpi = await pdfWithUpi.length();
        expect(
          sizeWithUpi,
          greaterThan(sizeWithoutUpi),
          reason: 'Regenerated invoice PDF must embed the UPI QR code',
        );
      },
    );
  });
}
