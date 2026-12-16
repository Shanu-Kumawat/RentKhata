/// Headless real-screen capture tool for Google Play Store assets.
///
/// Boots the REAL RentKhata screens on a real seeded Drift SQLite database,
/// loads bundled Plus Jakarta Sans, Inter, MaterialIcons, Phosphor, and
/// NotoSansDevanagari fonts (zero Ahem tofu), and writes crisp 3x PNGs into
/// `playstore/raw/`, plus a real Invoice PDF (with embedded UPI QR) and an
/// optional demo backup ZIP in `/tmp/opencode/rentkhata_demo_backup.zip`.
///
/// Run with:
///   flutter test tool/generate_store_screenshots_test.dart
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rent_khata/core/theme/app_colors.dart';
import 'package:rent_khata/core/theme/app_theme.dart';
import 'package:rent_khata/domain/entities/bill.dart';
import 'package:rent_khata/domain/entities/expense.dart';
import 'package:rent_khata/domain/entities/payment.dart';
import 'package:rent_khata/l10n/app_localizations.dart';
import 'package:rent_khata/presentation/screens/billing/bill_detail_screen.dart';
import 'package:rent_khata/presentation/screens/dashboard/dashboard_screen.dart';
import 'package:rent_khata/presentation/screens/reports/reports_screen.dart';
import 'package:rent_khata/presentation/screens/rooms/room_detail_screen.dart';

import '../test/e2e/harness.dart';

Future<void> _loadFontFile(FontLoader loader, String path) async {
  final file = File(path);
  if (await file.exists()) {
    final bytes = await file.readAsBytes();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
}

Future<void> _loadAllRealFonts() async {
  GoogleFonts.config.allowRuntimeFetching = false;

  // Material Icons from Flutter SDK cache (derived dynamically, no hardcoded user paths)
  final homeDir = Platform.environment['HOME'] ?? '';
  final pubCache = Platform.environment['PUB_CACHE'] ?? '$homeDir/.pub-cache';
  final flutterRoot =
      Platform.environment['FLUTTER_ROOT'] ??
      File(Platform.resolvedExecutable).parent.parent.parent.parent.parent.path;
  final materialCandidates = [
    '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    '$homeDir/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  ];
  for (final p in materialCandidates) {
    if (await File(p).exists()) {
      final ml = FontLoader('MaterialIcons');
      await _loadFontFile(ml, p);
      await ml.load();
      break;
    }
  }

  // Phosphor Icons
  final phosphorBase =
      '$pubCache/hosted/pub.dev/phosphoricons_flutter-1.0.0/lib/fonts';
  const phosphorMap = {
    'packages/phosphoricons_flutter/PhosphorRegular': 'Phosphor.ttf',
    'packages/phosphoricons_flutter/PhosphorThin': 'Phosphor-Thin.ttf',
    'packages/phosphoricons_flutter/PhosphorLight': 'Phosphor-Light.ttf',
    'packages/phosphoricons_flutter/PhosphorBold': 'Phosphor-Bold.ttf',
    'packages/phosphoricons_flutter/PhosphorFill': 'Phosphor-Fill.ttf',
    'packages/phosphoricons_flutter/PhosphorDuotone': 'Phosphor-Duotone.ttf',
  };
  for (final entry in phosphorMap.entries) {
    final fullPath = '$phosphorBase/${entry.value}';
    if (await File(fullPath).exists()) {
      final fl = FontLoader(entry.key);
      await _loadFontFile(fl, fullPath);
      await fl.load();
    }
  }

  // Preload EVERY GoogleFonts variant family name explicitly so zero Ahem
  // fallback blocks can appear on the first frame (including w800/w900 weights
  // not separately bundled in assets/google_fonts/).
  const googleFontVariants = {
    'Inter_regular': 'assets/google_fonts/Inter-Regular.ttf',
    'Inter_500': 'assets/google_fonts/Inter-Medium.ttf',
    'Inter_600': 'assets/google_fonts/Inter-SemiBold.ttf',
    'Inter_700': 'assets/google_fonts/Inter-Bold.ttf',
    'Inter_800': 'assets/google_fonts/Inter-Bold.ttf',
    'Inter_900': 'assets/google_fonts/Inter-Bold.ttf',
    'PlusJakartaSans_regular': 'assets/google_fonts/PlusJakartaSans-Regular.ttf',
    'PlusJakartaSans_500': 'assets/google_fonts/PlusJakartaSans-Medium.ttf',
    'PlusJakartaSans_600': 'assets/google_fonts/PlusJakartaSans-SemiBold.ttf',
    'PlusJakartaSans_700': 'assets/google_fonts/PlusJakartaSans-Bold.ttf',
    'PlusJakartaSans_800': 'assets/google_fonts/PlusJakartaSans-ExtraBold.ttf',
    'PlusJakartaSans_900': 'assets/google_fonts/PlusJakartaSans-ExtraBold.ttf',
  };
  for (final entry in googleFontVariants.entries) {
    final fl = FontLoader(entry.key);
    await _loadFontFile(fl, entry.value);
    await fl.load();
  }

  const devanagariFiles = [
    '/usr/share/fonts/noto/NotoSansDevanagari-Regular.ttf',
    '/usr/share/fonts/noto/NotoSansDevanagari-Medium.ttf',
    '/usr/share/fonts/noto/NotoSansDevanagari-Bold.ttf',
    '/usr/share/fonts/noto/NotoSansDevanagari-Black.ttf',
  ];

  // GoogleFonts sets fontFamily='Inter_600' with fontFamilyFallback=['Inter']
  // (and 'PlusJakartaSans_800' with fontFamilyFallback=['PlusJakartaSans']).
  // Registering NotoSansDevanagari ONLY into the fallback family names
  // ('Inter', 'PlusJakartaSans', 'NotoSansDevanagari') lets GoogleFonts serve
  // crisp Latin/₹ glyphs from assets/google_fonts/*.ttf while every Devanagari
  // glyph cleanly resolves from NotoSansDevanagari instead of colliding at the
  // same weight with Inter-Regular.ttf.
  for (final family in [
    'NotoSansDevanagari',
    'Inter',
    'PlusJakartaSans',
  ]) {
    final loader = FontLoader(family);
    for (final p in devanagariFiles) {
      await _loadFontFile(loader, p);
    }
    await loader.load();
  }

  // Bind Inter into Roboto so any plain ThemeData / Material text without
  // GoogleFonts uses Inter (and falls back to NotoSansDevanagari via theme).
  final roboto = FontLoader('Roboto');
  for (final f in [
    'assets/google_fonts/Inter-Regular.ttf',
    'assets/google_fonts/Inter-Medium.ttf',
    'assets/google_fonts/Inter-SemiBold.ttf',
    'assets/google_fonts/Inter-Bold.ttf',
  ]) {
    await _loadFontFile(roboto, f);
  }
  await roboto.load();
}

ThemeData _withHindiFallback(ThemeData base) {
  final tt = base.textTheme;
  TextStyle? addFallback(TextStyle? s) =>
      s?.copyWith(fontFamilyFallback: const ['NotoSansDevanagari']);
  return base.copyWith(
    textTheme: tt.copyWith(
      displayLarge: addFallback(tt.displayLarge),
      displayMedium: addFallback(tt.displayMedium),
      displaySmall: addFallback(tt.displaySmall),
      headlineLarge: addFallback(tt.headlineLarge),
      headlineMedium: addFallback(tt.headlineMedium),
      headlineSmall: addFallback(tt.headlineSmall),
      titleLarge: addFallback(tt.titleLarge),
      titleMedium: addFallback(tt.titleMedium),
      titleSmall: addFallback(tt.titleSmall),
      bodyLarge: addFallback(tt.bodyLarge),
      bodyMedium: addFallback(tt.bodyMedium),
      bodySmall: addFallback(tt.bodySmall),
      labelLarge: addFallback(tt.labelLarge),
      labelMedium: addFallback(tt.labelMedium),
      labelSmall: addFallback(tt.labelSmall),
    ),
  );
}

class _ShellPreview extends StatelessWidget {
  final Widget child;
  final int selectedIndex;
  const _ShellPreview({required this.child, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isHi = Localizations.localeOf(context).languageCode == 'hi';
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (_) {},
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard),
            label: isHi ? 'डैशबोर्ड' : 'Dashboard',
          ),
          NavigationDestination(
            icon: const Icon(Icons.home_work_outlined),
            selectedIcon: const Icon(Icons.home_work),
            label: l10n.properties,
          ),
          NavigationDestination(
            icon: const Icon(Icons.people_outlined),
            selectedIcon: const Icon(Icons.people),
            label: l10n.tenants,
          ),
          NavigationDestination(
            icon: const Icon(Icons.assessment_outlined),
            selectedIcon: const Icon(Icons.assessment),
            label: l10n.reports,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: l10n.settings,
          ),
        ],
      ),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('capture real Play Store raw screens + invoice PDF + demo backup',
      (tester) async {
    await tester.runAsync(_loadAllRealFonts);

    final outDir = Directory('playstore/raw');
    await tester.runAsync(() async {
      await outDir.create(recursive: true);
    });

    final app = E2eApp();
    await tester.runAsync(app.start);
    addTearDown(() async => app.stop());

    // Seed realistic Indian landlord ledger
    final now = DateTime.now();
    final currMonth = now.month;
    final currYear = now.year;
    final prevMonthDate = DateTime(now.year, now.month - 1, 1);

    late Bill electricityBill;
    late Bill rentInvoiceBill;
    late int featuredRoomId;

    await tester.runAsync(() async {
      await app.landlordRepo.upsertLandlord(
        name: 'Rajesh Sharma',
        upiId: 'rajesh.sharma@okaxis',
        phone: '9876543210',
      );

      final prop1 = await app.propertyRepo.createProperty(
        name: 'Shanti Niwas',
        address: 'Sector 14, Udaipur',
      );
      final prop2 = await app.propertyRepo.createProperty(
        name: 'Green View PG',
        address: 'Hiran Magri, Udaipur',
      );

      final r101 = await app.propertyRepo.createRoom(
        propertyId: prop1,
        roomNumber: '101',
        baseRent: 12000,
        hasElectricityMeter: true,
        currentElectricityRate: 8.0,
      );
      final r102 = await app.propertyRepo.createRoom(
        propertyId: prop1,
        roomNumber: '102',
        baseRent: 10500,
        hasElectricityMeter: true,
        currentElectricityRate: 8.0,
      );
      final r103 = await app.propertyRepo.createRoom(
        propertyId: prop1,
        roomNumber: '103',
        baseRent: 9500,
        hasElectricityMeter: true,
        currentElectricityRate: 8.0,
      );
      await app.propertyRepo.createRoom(
        propertyId: prop1,
        roomNumber: '104',
        baseRent: 9500,
      );

      final r201 = await app.propertyRepo.createRoom(
        propertyId: prop2,
        roomNumber: '201',
        baseRent: 8500,
        hasElectricityMeter: true,
        currentElectricityRate: 8.0,
      );
      final r202 = await app.propertyRepo.createRoom(
        propertyId: prop2,
        roomNumber: '202',
        baseRent: 8000,
        hasElectricityMeter: true,
        currentElectricityRate: 8.0,
      );
      featuredRoomId = r101;

      final t1 = await app.tenantRepo.createTenant(
        name: 'Rahul Verma',
        phone: '9829011223',
      );
      final t2 = await app.tenantRepo.createTenant(
        name: 'Priya Patel',
        phone: '9829044556',
      );
      final t3 = await app.tenantRepo.createTenant(
        name: 'Amit Joshi',
        phone: '9829077889',
      );
      final t4 = await app.tenantRepo.createTenant(
        name: 'Sneha Nair',
        phone: '9784512300',
      );
      final t5 = await app.tenantRepo.createTenant(
        name: 'Vikram Singh',
        phone: '9784599811',
      );

      final occ1 = await app.tenantRepo.createOccupancy(
        roomId: r101,
        tenantId: t1,
        moveInDate: DateTime(prevMonthDate.year, prevMonthDate.month, 15),
        agreedRent: 12000,
        securityDeposit: 24000,
      );
      final occ2 = await app.tenantRepo.createOccupancy(
        roomId: r102,
        tenantId: t2,
        moveInDate: DateTime(prevMonthDate.year, prevMonthDate.month, 5),
        agreedRent: 10500,
        securityDeposit: 21000,
      );
      final occ3 = await app.tenantRepo.createOccupancy(
        roomId: r103,
        tenantId: t3,
        moveInDate: DateTime(prevMonthDate.year, prevMonthDate.month, 10),
        agreedRent: 9500,
        securityDeposit: 19000,
      );
      final occ4 = await app.tenantRepo.createOccupancy(
        roomId: r201,
        tenantId: t4,
        moveInDate: DateTime(prevMonthDate.year, prevMonthDate.month, 1),
        agreedRent: 8500,
        securityDeposit: 17000,
      );
      final occ5 = await app.tenantRepo.createOccupancy(
        roomId: r202,
        tenantId: t5,
        moveInDate: DateTime(currYear, currMonth, 1),
        agreedRent: 8000,
        securityDeposit: 16000,
      );

      // Paid rent bills this month
      final b1 = await app.billingRepo.createBill(
        occupancyId: occ1,
        billType: BillType.rent,
        billingMonth: currMonth,
        billingYear: currYear,
        amount: 12000,
        dueDate: now.add(const Duration(days: 5)),
        periodStartDate: DateTime(prevMonthDate.year, prevMonthDate.month, 15),
        periodEndDate: DateTime(currYear, currMonth, 14),
      );
      await app.billingRepo.recordPayment(
        billId: b1,
        amount: 12000,
        paymentMode: PaymentMode.upi,
        paymentDate: now.subtract(const Duration(days: 2)),
      );

      // Electricity bill for Room 101 with meter readings + partial payment
      final bElec = await app.billingRepo.createBill(
        occupancyId: occ1,
        billType: BillType.electricity,
        billingMonth: currMonth,
        billingYear: currYear,
        amount: 600,
        electricityPrevReading: 410,
        electricityCurrReading: 485,
        electricityRateAtBilling: 8.0,
        electricityCharges: 600,
        dueDate: now.add(const Duration(days: 4)),
        periodStartDate: DateTime(prevMonthDate.year, prevMonthDate.month, 15),
        periodEndDate: DateTime(currYear, currMonth, 14),
      );
      await app.billingRepo.markBillAsSent(bElec);
      electricityBill = (await app.billingRepo.getBillById(bElec))!;

      // Unpaid overdue rent bill for Room 102 (also used to generate the real PDF with UPI QR!)
      final b2 = await app.billingRepo.createBill(
        occupancyId: occ2,
        billType: BillType.rent,
        billingMonth: currMonth,
        billingYear: currYear,
        amount: 10500,
        dueDate: now.subtract(const Duration(days: 3)),
        periodStartDate: DateTime(prevMonthDate.year, prevMonthDate.month, 5),
        periodEndDate: DateTime(currYear, currMonth, 4),
      );
      await app.billingRepo.recordPayment(
        billId: b2,
        amount: 4000,
        paymentMode: PaymentMode.upi,
        paymentDate: now.subtract(const Duration(days: 4)),
      );
      rentInvoiceBill = (await app.billingRepo.getBillById(b2))!;

      // Paid bills for Rooms 103, 201, 202
      for (final item in [(occ3, 9500.0), (occ4, 8500.0), (occ5, 8000.0)]) {
        final bid = await app.billingRepo.createBill(
          occupancyId: item.$1,
          billType: BillType.rent,
          billingMonth: currMonth,
          billingYear: currYear,
          amount: item.$2,
          dueDate: now.add(const Duration(days: 6)),
        );
        await app.billingRepo.recordPayment(
          billId: bid,
          amount: item.$2,
          paymentMode: PaymentMode.upi,
          paymentDate: now.subtract(const Duration(days: 1)),
        );
      }

      // Previous month collected bills for healthy FY net profit
      for (final item in [(occ1, 12000.0), (occ2, 10500.0), (occ4, 8500.0)]) {
        final bid = await app.billingRepo.createBill(
          occupancyId: item.$1,
          billType: BillType.rent,
          billingMonth: prevMonthDate.month,
          billingYear: prevMonthDate.year,
          amount: item.$2,
          dueDate: prevMonthDate.add(const Duration(days: 10)),
        );
        await app.billingRepo.recordPayment(
          billId: bid,
          amount: item.$2,
          paymentMode: PaymentMode.bankTransfer,
          paymentDate: prevMonthDate.add(const Duration(days: 5)),
        );
      }

      // Realistic property expenses
      await app.expenseRepo.addExpense(
        Expense(
          id: 0,
          amount: 2400,
          category: ExpenseCategory.repairs,
          date: now.subtract(const Duration(days: 6)),
          description: 'Water motor servicing',
          propertyId: prop1,
          createdAt: now,
        ),
      );
      await app.expenseRepo.addExpense(
        Expense(
          id: 0,
          amount: 1800,
          category: ExpenseCategory.cleaning,
          date: now.subtract(const Duration(days: 12)),
          description: 'Common area cleaning & supplies',
          propertyId: prop2,
          createdAt: now,
        ),
      );

      // Generate real Invoice PDF (with embedded UPI QR) and rasterize via pdftoppm
      final pdfFile = await app.invoicePdfService.generateInvoice(
        bill: rentInvoiceBill,
        landlordName: 'Rajesh Sharma',
        landlordPhone: '9876543210',
        landlordUpiId: 'rajesh.sharma@okaxis',
      );
      await pdfFile.copy('/tmp/opencode/sample_invoice.pdf');
      final res = await Process.run('pdftoppm', [
        '-png',
        '-r',
        '300',
        '-singlefile',
        '/tmp/opencode/sample_invoice.pdf',
        'playstore/raw/invoice_pdf_page',
      ]);
      expect(res.exitCode, 0, reason: 'pdftoppm failed: ${res.stderr}');

      // Also export an optional demo backup ZIP for manual phone smoke-testing
      final backupFile = await app.backupService.createBackup();
      await backupFile.copy('/tmp/opencode/rentkhata_demo_backup.zip');
    });

    // Helper to capture a real mounted screen at crisp 3x phone resolution
    Future<void> captureScreen({
      required String fileName,
      required Widget child,
      required ThemeData theme,
      Locale locale = const Locale('en'),
    }) async {
      final key = GlobalKey();
      tester.view.physicalSize = const Size(1170, 2532); // 390x844 @ 3x
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: app.container,
          child: RepaintBoundary(
            key: key,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: _withHindiFallback(theme),
              locale: locale,
              builder: (context, widget) => DefaultTextStyle.merge(
                style: const TextStyle(
                  fontFamilyFallback: ['NotoSansDevanagari'],
                ),
                child: widget ?? const SizedBox.shrink(),
              ),
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [Locale('en'), Locale('hi')],
              home: child,
            ),
          ),
        ),
      );

      // Let async Drift queries, GoogleFonts, and entrance animations settle
      await tester.runAsync(() => GoogleFonts.pendingFonts());
      for (int i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.runAsync(() => GoogleFonts.pendingFonts());
      await tester.pump(const Duration(milliseconds: 100));

      await tester.runAsync(() async {
        final boundary =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 3.0);
        final byteData =
            await image.toByteData(format: ui.ImageByteFormat.png);
        final file = File('playstore/raw/$fileName');
        await file.writeAsBytes(byteData!.buffer.asUint8List());
      });
    }

    // 1. Dashboard Light (EN)
    await captureScreen(
      fileName: 'dashboard_light.png',
      child: const _ShellPreview(selectedIndex: 0, child: DashboardScreen()),
      theme: lightTheme(palette: AppColorPalette.blue),
    );

    // 2. Electricity Bill Detail (EN Light)
    await captureScreen(
      fileName: 'bill_electricity_light.png',
      child: BillDetailScreen(bill: electricityBill),
      theme: lightTheme(palette: AppColorPalette.blue),
    );

    // 3. Dashboard Dark (EN Dark Brand Blue on true graphite)
    await captureScreen(
      fileName: 'dashboard_dark.png',
      child: const _ShellPreview(selectedIndex: 0, child: DashboardScreen()),
      theme: darkTheme(palette: AppColorPalette.blue),
    );

    // 4. Reports Overview (EN Light)
    await captureScreen(
      fileName: 'reports_light.png',
      child: const _ShellPreview(selectedIndex: 3, child: ReportsScreen()),
      theme: lightTheme(palette: AppColorPalette.blue),
    );

    // 5. Room Detail (EN Light — shows date-to-date cycle & tenant card)
    await captureScreen(
      fileName: 'room_detail_light.png',
      child: RoomDetailScreen(roomId: featuredRoomId),
      theme: lightTheme(palette: AppColorPalette.blue),
    );

    // 6. Dashboard Hindi (HI Light & Dark)
    await captureScreen(
      fileName: 'dashboard_hindi_light.png',
      child: const _ShellPreview(selectedIndex: 0, child: DashboardScreen()),
      theme: lightTheme(palette: AppColorPalette.blue),
      locale: const Locale('hi'),
    );
    await captureScreen(
      fileName: 'dashboard_hindi_dark.png',
      child: const _ShellPreview(selectedIndex: 0, child: DashboardScreen()),
      theme: darkTheme(palette: AppColorPalette.blue),
      locale: const Locale('hi'),
    );
    await captureScreen(
      fileName: 'bill_electricity_hindi_light.png',
      child: BillDetailScreen(bill: electricityBill),
      theme: lightTheme(palette: AppColorPalette.blue),
      locale: const Locale('hi'),
    );
    await captureScreen(
      fileName: 'reports_hindi_light.png',
      child: const _ShellPreview(selectedIndex: 3, child: ReportsScreen()),
      theme: lightTheme(palette: AppColorPalette.blue),
      locale: const Locale('hi'),
    );
    await captureScreen(
      fileName: 'room_detail_hindi_light.png',
      child: RoomDetailScreen(roomId: featuredRoomId),
      theme: lightTheme(palette: AppColorPalette.blue),
      locale: const Locale('hi'),
    );
  });
}
