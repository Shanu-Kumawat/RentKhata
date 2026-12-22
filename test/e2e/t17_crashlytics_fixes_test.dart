/// T17 — Regression tests for Crashlytics v1.0.0 / v1.0.1 crashes:
/// 1. Duplicate Hero tag (`fab_property_detail_1`) when two
///    PropertyDetailScreen routes for the same property coexist on a Navigator.
/// 2. `RangeError (length): Invalid value: Valid value range is empty: 0` in
///    PDF preview when a rasterized page arrives after dispose or when parent
///    state changes (e.g. UPI tip banner appearing).
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rent_khata/core/theme/app_theme.dart';
import 'package:rent_khata/l10n/app_localizations.dart';
import 'package:rent_khata/presentation/screens/pdf/pdf_preview_screen.dart';
import 'package:rent_khata/presentation/screens/properties/property_detail_screen.dart';
import 'package:rent_khata/presentation/widgets/share_bottom_sheet.dart';

import 'harness.dart';

/// Valid 1x1 transparent PNG bytes so Flutter's Image codec decodes cleanly.
final Uint8List _k1x1Png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() async => app.stop());

  Widget wrapApp(Widget home) {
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
        home: home,
      ),
    );
  }

  group('T17: Crashlytics regression fixes', () {
    testWidgets(
      'pushing PropertyDetailScreen twice for the same property causes no Hero tag collision',
      (tester) async {
        final propertyId = await app.propertyRepo.createProperty(
          name: 'Hero Tower',
        );
        await app.propertyRepo.createRoom(
          propertyId: propertyId,
          roomNumber: '101',
        );

        await tester.pumpWidget(
          wrapApp(
            Scaffold(
              body: Builder(
                builder: (context) => Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              PropertyDetailScreen(propertyId: propertyId),
                        ),
                      );
                    },
                    child: const Text('Push Property'),
                  ),
                ),
              ),
            ),
          ),
        );

        // Push PropertyDetailScreen #1 so its FAB renders.
        await tester.tap(find.text('Push Property'));
        for (int i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(find.byType(FloatingActionButton), findsOneWidget);

        // Push a second PropertyDetailScreen for the SAME propertyId on top.
        // Previously, both FABs shared `heroTag: 'fab_property_detail_$id'`
        // and threw a fatal HeroController exception during the route transition.
        final navState = tester.state<NavigatorState>(find.byType(Navigator));
        navState.push(
          MaterialPageRoute<void>(
            builder: (_) => PropertyDetailScreen(propertyId: propertyId),
          ),
        );
        for (int i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }

        expect(tester.takeException(), isNull);
        expect(find.byType(PropertyDetailScreen), findsOneWidget);
      },
    );

    testWidgets(
      'PdfPreviewScreen survives mid-raster dispose and does not re-raster when UPI tip banner appears',
      (tester) async {
        final sampleBytes = Uint8List.fromList(const [0x25, 0x50, 0x44, 0x46]);
        final pdfFile = File('${app.appDir.path}/sample_invoice.pdf');

        int rasterInvocations = 0;
        bool wasCanceled = false;
        final controller = StreamController<PdfPreviewRenderedPage>.broadcast(
          onCancel: () => wasCanceled = true,
        );
        addTearDown(() async {
          if (!controller.isClosed) await controller.close();
        });

        await tester.pumpWidget(
          wrapApp(
            Scaffold(
              body: Builder(
                builder: (context) => Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => PdfPreviewScreen(
                            pdfFile: pdfFile,
                            title: 'Invoice',
                            shareContentType: ShareContentType.invoice,
                            onRegenerateWithUpi: (_) async => pdfFile,
                            bytesLoaderOverride: () async => sampleBytes,
                            rasterLoaderOverride: (bytes, dpi) {
                              rasterInvocations++;
                              return controller.stream;
                            },
                          ),
                        ),
                      );
                    },
                    child: const Text('Open PDF'),
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open PDF'));
        for (int i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }

        expect(rasterInvocations, 1);

        // Page 1 arrives and UPI tip banner becomes visible (parent setState).
        controller.add(
          PdfPreviewRenderedPage(pngBytes: _k1x1Png, width: 100, height: 140),
        );
        for (int i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }

        expect(find.byType(Image), findsOneWidget);
        expect(
          rasterInvocations,
          1,
          reason:
              'Unrelated parent rebuilds (UPI tip banner) must not re-raster PDF',
        );

        // User navigates back while page 2 is still being rasterized.
        final navState = tester.state<NavigatorState>(find.byType(Navigator));
        navState.pop();
        for (int i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }

        expect(wasCanceled, isTrue);

        // Late raster page arrives AFTER dispose() cleared pages — must NOT
        // throw RangeError or any uncaught FlutterError.
        controller.add(
          PdfPreviewRenderedPage(pngBytes: _k1x1Png, width: 100, height: 140),
        );
        await controller.close();
        await tester.pump(const Duration(milliseconds: 100));

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'PdfPreviewScreen shows localized fallback message if raster stream errors',
      (tester) async {
        final sampleBytes = Uint8List.fromList(const [0x00, 0x01]);
        final pdfFile = File('${app.appDir.path}/broken.pdf');

        await tester.pumpWidget(
          wrapApp(
            PdfPreviewScreen(
              pdfFile: pdfFile,
              title: 'Broken PDF',
              bytesLoaderOverride: () async => sampleBytes,
              rasterLoaderOverride: (_, __) =>
                  Stream<PdfPreviewRenderedPage>.error(
                    StateError('Simulated corrupt PDF'),
                  ),
            ),
          ),
        );

        for (int i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }

        expect(tester.takeException(), isNull);
        expect(find.text('Unable to load PDF preview'), findsOneWidget);
      },
    );
  });
}
