/// T15 — Regression tests for the "Never Miss a Payment" PermissionPromptSheet
/// stuck-sheet bug: verifies that accepting notifications closes the sheet
/// cleanly on grant, on PlatformException, on reschedule failure, and under
/// rapid double-taps without ever trapping the user.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rent_khata/core/theme/app_theme.dart';
import 'package:rent_khata/l10n/app_localizations.dart';
import 'package:rent_khata/presentation/screens/onboarding/widgets/permission_prompt_sheet.dart';

import 'harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late E2eApp app;

  setUp(() async {
    app = E2eApp();
    await app.start();
  });
  tearDown(() async => app.stop());

  Widget mountSheetHost(Widget sheet) {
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
                    isDismissible: true,
                    enableDrag: true,
                    builder: (_) => sheet,
                  );
                },
                child: const Text('Open Prompt'),
              ),
            ),
          ),
        ),
      ),
    );
  }

  group('T15: PermissionPromptSheet never gets stuck', () {
    testWidgets(
      'tapping Yes closes cleanly even if OS permission throws PlatformException',
      (tester) async {
        await tester.pumpWidget(
          mountSheetHost(
            PermissionPromptSheet(
              variant: PermissionVariant.notifications,
              requestNotificationPermissionOverride: () async {
                throw PlatformException(
                  code: 'permissionRequestInProgress',
                  message: 'Another permission request is already in progress',
                );
              },
            ),
          ),
        );

        await tester.tap(find.text('Open Prompt'));
        for (int i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(find.text('Never Miss a Payment'), findsOneWidget);

        await tester.tap(find.text('Yes'));
        for (int i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }

        // Sheet MUST be dismissed, never trapped!
        expect(find.text('Never Miss a Payment'), findsNothing);
      },
    );

    testWidgets(
      'tapping Yes closes cleanly on grant even if reschedule throws, and blocks double-taps',
      (tester) async {
        int permissionCalls = 0;
        final completer = Completer<bool>();

        await tester.pumpWidget(
          mountSheetHost(
            PermissionPromptSheet(
              variant: PermissionVariant.notifications,
              requestNotificationPermissionOverride: () {
                permissionCalls++;
                return completer.future;
              },
              rescheduleOverride: () async {
                throw StateError('Simulated scheduler failure');
              },
            ),
          ),
        );

        await tester.tap(find.text('Open Prompt'));
        for (int i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(find.text('Never Miss a Payment'), findsOneWidget);

        // Rapid double-tap on Yes while first request is still pending
        await tester.tap(find.text('Yes'));
        await tester.pump();
        final yesButton = find.byType(FilledButton);
        await tester.tap(yesButton, warnIfMissed: false);
        await tester.pump();

        expect(
          permissionCalls,
          1,
          reason: 'Re-entrancy guard must prevent duplicate permission calls',
        );

        // Resolve permission as granted; even with reschedule throwing, sheet pops
        completer.complete(true);
        for (int i = 0; i < 12; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }

        expect(find.text('Never Miss a Payment'), findsNothing);

        // Verify notification settings were actually persisted to SQLite
        final rows = await app.db.select(app.db.notificationSettings).get();
        expect(rows, isNotEmpty);
        expect(rows.every((r) => r.enabled), isTrue);
      },
    );
  });
}
