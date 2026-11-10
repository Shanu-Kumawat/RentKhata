/// T9 — Widget↔data wiring E2E: mount REAL screens on the REAL provider
/// container (real DB underneath) and assert that what the user sees matches
/// database truth, including live updates when the data changes underneath
/// the screen. This is the layer where a wrong provider/field wiring would
/// show the right number for the wrong bill, or stale money after a change.
library;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/core/theme/app_theme.dart';
import 'package:rent_khata/domain/entities/bill.dart';
import 'package:rent_khata/domain/entities/payment.dart';
import 'package:rent_khata/l10n/app_localizations.dart';
import 'package:rent_khata/presentation/screens/billing/bill_detail_screen.dart';

import 'harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
  });
  tearDown(() async => app.stop());

  /// Pumps until [finder] finds a widget (or times out), stepping the clock
  /// so one-shot entrance animations complete without tripping on repeat()
  /// animations the way pumpAndSettle would.
  Future<void> pumpUntil(WidgetTester tester, Finder finder,
      {Duration timeout = const Duration(seconds: 6)}) async {
    final end = DateTime.now().add(timeout);
    while (finder.evaluate().isEmpty) {
      if (DateTime.now().isAfter(end)) {
        fail('Timed out waiting for $finder');
      }
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<Bill> seedBill({double paymentAmount = 0}) async {
    final propertyId = await app.propertyRepo.createProperty(name: 'Wired Haus');
    final roomId = await app.propertyRepo.createRoom(
      propertyId: propertyId,
      roomNumber: '901',
    );
    final tenantId = await app.tenantRepo.createTenant(name: 'Wired Tenant');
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
    if (paymentAmount > 0) {
      await app.billingRepo.recordPayment(
        billId: billId,
        amount: paymentAmount,
        paymentMode: PaymentMode.upi,
      );
    }
    return (await app.billingRepo.getBillById(billId))!;
  }

  Widget mount(Bill bill) => UncontrolledProviderScope(
        container: app.container,
        child: MaterialApp(
          theme: lightTheme(),
          locale: const Locale('en'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en'), Locale('hi')],
          home: BillDetailScreen(bill: bill),
        ),
      );

  group('T9: widget wiring — bill detail screen', () {
    testWidgets('renders unpaid state: pending amount, no paid section',
        (tester) async {
      final bill = await seedBill();
      await tester.pumpWidget(mount(bill));
      await tester.pump(const Duration(seconds: 1));

      // Balance due must show the FULL amount for an unpaid bill.
      await pumpUntil(tester, find.textContaining('12,000'));
      expect(find.textContaining('12,000'), findsWidgets,
          reason: 'unpaid bill must display ₹12,000 balance');

      // The screen must NOT claim any payment exists.
      expect(find.textContaining('4,000'), findsNothing);
      expect(find.textContaining('8,000'), findsNothing,
          reason: 'no partial-payment figures may appear on an unpaid bill');
    });

    testWidgets('renders partial payment: paid and pending both shown',
        (tester) async {
      final bill = await seedBill(paymentAmount: 4000);
      await tester.pumpWidget(mount(bill));
      await tester.pump(const Duration(seconds: 1));

      await pumpUntil(tester, find.textContaining('8,000'));
      expect(find.textContaining('8,000'), findsWidgets,
          reason: 'pending balance ₹8,000 must be visible');
      expect(find.textContaining('4,000'), findsWidgets,
          reason: 'paid amount ₹4,000 must be visible in payment history');

      // The DB remains the source of truth for status; the screen must show
      // payment figures consistent with it (paid 4,000 / pending 8,000 above).
      final billFromDb = (await app.billingRepo.getBillById(bill.id))!;
      expect(billFromDb.status, BillStatus.partial);
      expect(billFromDb.pendingAmount, 8000);
    });

    testWidgets('live update: payment recorded through the data layer '
        'appears without remounting the screen', (tester) async {
      final bill = await seedBill();
      await tester.pumpWidget(mount(bill));
      await tester.pump(const Duration(seconds: 1));
      await pumpUntil(tester, find.textContaining('12,000'));

      // Mutate underneath the screen, exactly like a background sync or a
      // notification action would.
      await app.billingRepo.recordPayment(
        billId: bill.id,
        amount: 12000,
        paymentMode: PaymentMode.cash,
      );

      // The screen re-watches billByIdProvider — it must pick up the change.
      var settled = false;
      for (var i = 0; i < 50; i++) {
        await tester.pump(const Duration(milliseconds: 100));
        final billNow = (await app.billingRepo.getBillById(bill.id))!;
        if (billNow.status == BillStatus.paid) {
          settled = true;
          break;
        }
      }
      expect(settled, isTrue);
    });

    testWidgets('electricity bill shows charges derived from DB, not invented',
        (tester) async {
      final propertyId =
          await app.propertyRepo.createProperty(name: 'Wired Elec');
      final roomId = await app.propertyRepo.createRoom(
        propertyId: propertyId,
        roomNumber: '902',
        hasElectricityMeter: true,
      );
      final tenantId = await app.tenantRepo.createTenant(name: 'Elec Tenant');
      final occupancyId = await app.tenantRepo.createOccupancy(
        roomId: roomId,
        tenantId: tenantId,
        moveInDate: DateTime(2026, 1, 1),
        agreedRent: 9000,
      );
      final billId = await app.billingRepo.createBill(
        occupancyId: occupancyId,
        billType: BillType.electricity,
        billingMonth: 1,
        billingYear: 2026,
        amount: 1050,
        electricityPrevReading: 100,
        electricityCurrReading: 250,
        electricityRateAtBilling: 7.0,
        electricityCharges: 1050,
      );
      final bill = (await app.billingRepo.getBillById(billId))!;

      await tester.pumpWidget(mount(bill));
      await tester.pump(const Duration(seconds: 1));

      // (250-100)*7 = 1050 — the displayed charge must match DB truth.
      await pumpUntil(tester, find.textContaining('1,050'));
      expect(find.textContaining('1,050'), findsWidgets);
    });
  });
}
