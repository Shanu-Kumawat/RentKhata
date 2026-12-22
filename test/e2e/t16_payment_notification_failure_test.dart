/// T16 — Regression test for the release-only "invalid_icon" payment bug.
///
/// In release builds R8 resource shrinking stripped `@drawable/ic_notification`,
/// which made LocalNotificationService throw PlatformException(invalid_icon)
/// *after* the payment had already been committed to SQLite. The record sheet
/// stayed open and no receipt appeared. This test reproduces the platform
/// failure and verifies the payment sheet still closes and shows the receipt.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rent_khata/core/theme/app_theme.dart';
import 'package:rent_khata/domain/entities/bill.dart';
import 'package:rent_khata/l10n/app_localizations.dart';
import 'package:rent_khata/presentation/screens/billing/receipt_dialog.dart';
import 'package:rent_khata/presentation/screens/billing/record_payment_sheet.dart';

import 'harness.dart';

/// Simulates Android's response when the notification icon resource is missing.
class _InvalidIconNotificationsPlugin
    extends AndroidFlutterLocalNotificationsPlugin {
  @override
  Future<bool> initialize({
    required AndroidInitializationSettings settings,
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
    DidReceiveBackgroundNotificationResponseCallback?
    onDidReceiveBackgroundNotificationResponse,
  }) async {
    throw PlatformException(
      code: 'invalid_icon',
      message:
          'The resource @drawable/ic_notification could not be found. '
          'Please make sure it has been added as a drawable resource to your '
          'Android head project.',
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
    SharedPreferences.setMockInitialValues({'review_has_clicked_rate': true});
    FlutterLocalNotificationsPlatform.instance =
        _InvalidIconNotificationsPlugin();
  });

  tearDown(() async => app.stop());

  Future<void> pumpUntil(WidgetTester tester, Finder finder) async {
    final end = DateTime.now().add(const Duration(seconds: 6));
    while (finder.evaluate().isEmpty) {
      if (DateTime.now().isAfter(end)) {
        fail('Timed out waiting for $finder');
      }
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<Bill> seedRentBill() async {
    final propertyId = await app.propertyRepo.createProperty(name: 'Icon Bug');
    final roomId = await app.propertyRepo.createRoom(
      propertyId: propertyId,
      roomNumber: '401',
    );
    final tenantId = await app.tenantRepo.createTenant(name: 'Payer');
    final occupancyId = await app.tenantRepo.createOccupancy(
      roomId: roomId,
      tenantId: tenantId,
      moveInDate: DateTime(2026, 1, 1),
      agreedRent: 5000,
    );
    final billId = await app.billingRepo.createBill(
      occupancyId: occupancyId,
      billType: BillType.rent,
      billingMonth: 1,
      billingYear: 2026,
      amount: 5000,
      dueDate: DateTime(2026, 2, 10),
    );
    return (await app.billingRepo.getBillById(billId))!;
  }

  Widget mountHost(Bill bill) {
    return UncontrolledProviderScope(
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
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: ElevatedButton(
                onPressed: () {
                  showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) => RecordPaymentSheet(bill: bill),
                  );
                },
                child: const Text('Open Payment'),
              ),
            ),
          ),
        ),
      ),
    );
  }

  group('T16: payment recording survives notification icon failure', () {
    testWidgets(
      'sheet closes, receipt opens, and payment is saved when notification '
      'plugin throws PlatformException(invalid_icon)',
      (tester) async {
        final bill = await seedRentBill();
        await tester.pumpWidget(mountHost(bill));

        await tester.tap(find.text('Open Payment'));
        for (int i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(find.text('Record Payment'), findsWidgets);

        await tester.tap(find.widgetWithText(FilledButton, 'Record Payment'));
        await pumpUntil(tester, find.byType(ReceiptDialog));
        // Let the bottom-sheet pop animation finish before asserting removal.
        for (int i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }

        // Sheet must be gone and receipt must be visible.
        expect(find.text('Record Payment'), findsNothing);
        expect(find.byType(ReceiptDialog), findsOneWidget);

        // The DB write happened before the notification failure and persists.
        final updatedBill = (await app.billingRepo.getBillById(bill.id))!;
        expect(updatedBill.status, BillStatus.paid);
        expect(await app.billingRepo.getTotalPaidForBill(bill.id), 5000);
        final payments = await app.billingRepo.getPaymentsForBill(bill.id);
        expect(payments, hasLength(1));

        // Drain the celebration overlay's 4-second auto-dismiss timer.
        await tester.pump(const Duration(seconds: 5));
      },
    );
  });
}
