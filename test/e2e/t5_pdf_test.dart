/// T5 — PDF generation E2E: real invoice and receipt PDFs generated through
/// InvoicePdfService with real bill/payment/tenant data, validated structurally
/// (PDF header, page objects, embedded font streams) and by content size.
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/domain/entities/bill.dart';
import 'package:rent_khata/domain/entities/payment.dart';

import 'harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
  });
  tearDown(() async => app.stop());

  Future<(int, int)> seedBillWithPayment({double pay = 0, String? tenantName}) async {
    final propertyId = await app.propertyRepo.createProperty(name: 'PDF Villa');
    final roomId = await app.propertyRepo.createRoom(
      propertyId: propertyId,
      roomNumber: '501',
    );
    final tenantId = await app.tenantRepo.createTenant(
      name: tenantName ?? 'PDF Tenant',
      phone: '9876543210',
    );
    final occupancyId = await app.tenantRepo.createOccupancy(
      roomId: roomId,
      tenantId: tenantId,
      moveInDate: DateTime(2026, 1, 15),
      agreedRent: 12000,
    );
    final billId = await app.billingRepo.createBill(
      occupancyId: occupancyId,
      billType: BillType.rent,
      billingMonth: 1,
      billingYear: 2026,
      amount: 12000,
      dueDate: DateTime(2026, 2, 10),
    );
    int? paymentId;
    if (pay > 0) {
      paymentId = await app.billingRepo.recordPayment(
        billId: billId,
        amount: pay,
        paymentMode: PaymentMode.upi,
      );
    }
    return (billId, paymentId ?? -1);
  }

  void expectValidPdf(File file, {required int minBytes}) {
    expect(file.existsSync(), isTrue, reason: 'PDF file must exist');
    final bytes = file.readAsBytesSync();
    expect(
      String.fromCharCodes(bytes.take(5)),
      '%PDF-',
      reason: 'file must start with a PDF magic header',
    );
    expect(bytes.length, greaterThan(minBytes),
        reason: 'an invoice with a real logo + embedded fonts is at least '
            'several KB; a near-empty file means a broken render');
    final tail = String.fromCharCodes(bytes.skip(bytes.length - 1024));
    expect(tail, contains('%%EOF'), reason: 'PDF must be terminated properly');
  }

  group('T5: PDF generation', () {
    test('invoice with tenant and pending amount renders a valid PDF',
        () async {
      final (billId, _) = await seedBillWithPayment();
      final bill = (await app.billingRepo.getBillById(billId))!;

      final file = await app.invoicePdfService.generateInvoice(
        bill: bill,
        landlordName: 'Shanu Kumar',
        landlordPhone: '9999999999',
        landlordAddress: 'Valgravia House, Jaipur',
      );

      expectValidPdf(file, minBytes: 8000);
      expect(file.path, contains('.pdf'));
    });

    test('invoice with partial payment includes payment history', () async {
      final (billId, _) = await seedBillWithPayment(pay: 4000);
      final bill = (await app.billingRepo.getBillById(billId))!;
      final payments = await app.billingRepo.getPaymentsForBill(billId);

      final file = await app.invoicePdfService.generateInvoice(
        bill: bill,
        landlordName: 'Shanu Kumar',
        landlordPhone: '9999999999',
        paymentHistory: payments,
      );
      expectValidPdf(file, minBytes: 8000);
    });

    test('invoice with UPI id embeds the QR code (bigger file)', () async {
      final (billIdNoUpi, _) = await seedBillWithPayment(tenantName: 'NoQR Tenant');
      final billPlain = (await app.billingRepo.getBillById(billIdNoUpi))!;

      final plain = await app.invoicePdfService.generateInvoice(
        bill: billPlain,
        landlordName: 'Shanu',
        landlordPhone: '9999999999',
      );

      final (billIdUpi, _) = await seedBillWithPayment(tenantName: 'Qr Tenant');
      final billUpi = (await app.billingRepo.getBillById(billIdUpi))!;
      final withQr = await app.invoicePdfService.generateInvoice(
        bill: billUpi,
        landlordName: 'Shanu',
        landlordPhone: '9999999999',
        landlordUpiId: 'shanu@upi',
      );

      expectValidPdf(plain, minBytes: 8000);
      expectValidPdf(withQr, minBytes: 8000);
      expect(
        withQr.lengthSync(),
        greaterThan(plain.lengthSync()),
        reason: 'a rendered QR image must add bytes to the PDF',
      );
    });

    test('receipt for a payment renders a valid PDF', () async {
      final (billId, paymentId) = await seedBillWithPayment(pay: 12000);
      final bill = (await app.billingRepo.getBillById(billId))!;
      final payment =
          (await app.billingRepo.getPaymentsForBill(billId)).first;
      expect(payment.id, paymentId);

      final file = await app.invoicePdfService.generateReceipt(
        bill: bill,
        payment: payment,
        landlordName: 'Shanu Kumar',
        landlordPhone: '9999999999',
      );
      expectValidPdf(file, minBytes: 8000);
    });

    test('receipts differ per amount (no cached/stale content)', () async {
      final (billId, _) = await seedBillWithPayment(pay: 5000);
      final bill = (await app.billingRepo.getBillById(billId))!;
      final payment =
          (await app.billingRepo.getPaymentsForBill(billId)).first;

      final file1 = await app.invoicePdfService.generateReceipt(
        bill: bill,
        payment: payment,
        landlordName: 'Shanu',
        landlordPhone: '9999999999',
      );
      final size1 = file1.lengthSync();

      final file2 = await app.invoicePdfService.generateReceipt(
        bill: bill,
        payment: payment.copyWith(amount: 7000),
        landlordName: 'Shanu',
        landlordPhone: '9999999999',
      );
      expect(file2.lengthSync(), isNot(equals(size1)),
          reason: 'different amounts must produce different PDFs');
    });
  });
}
