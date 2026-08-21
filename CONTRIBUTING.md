# Contributing to RentKhata

Thanks for your interest in improving RentKhata!

## Dev setup

1. Install Flutter (stable) and the Android SDK.
2. `flutter pub get`
3. Copy `android/app/google-services.json.example` to `android/app/google-services.json` and fill it from your own Firebase project (or run `flutterfire configure`). This is only needed for analytics/crash reporting — see README.
4. `flutter run`

## Before opening a PR

Run all three; PRs must pass them:

```sh
dart format .
flutter analyze   # zero issues
flutter test      # all tests pass
```

## Guidelines

- **Localization:** user-facing strings go in `lib/l10n/app_en.arb` **and** `lib/l10n/app_hi.arb`, then run `flutter gen-l10n`. Never hardcode UI strings.
- **Commits:** short imperative messages prefixed with `feat:`, `fix:`, or `chore:` (matches existing history).
- **State/architecture:** follow the existing patterns — Riverpod providers in `lib/application/`, repositories over the Drift database in `lib/data/`, screens in `lib/presentation/`.
- **Privacy:** never add telemetry beyond what the privacy policy describes, and never log financial figures or tenant data.
- Keep PRs focused; one fix or feature per PR.

## Reporting bugs

Open a GitHub issue with steps to reproduce, expected vs actual behavior, and device/Android version. Security issues go to email instead — see [SECURITY.md](SECURITY.md).

## License

By contributing, you agree that your contributions are licensed under the MIT License that covers this project.
