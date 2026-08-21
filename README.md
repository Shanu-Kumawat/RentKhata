# RentKhata

Offline-first rent ledger for Indian landlords. Track properties, tenants, bills, and payments — your whole khata on your phone, with no account and no internet required.

**Website & policies:** [rentkhata.valgravia.com](https://rentkhata.valgravia.com/)

## Features

- **Properties, rooms & tenants** — organize your rentals and keep tenant details handy
- **Date-to-date billing cycles** — flexible cycles that match how you actually collect rent
- **Bills & receipts (PDF)** — generate invoices and payment receipts, share or print them
- **Electricity meter rates** — per-unit charges built into bills
- **Payment tracking** — record partial and full payments with a complete history
- **Rent reminders** — local notifications for due dates and overdue bills
- **Message templates** — ready-to-send rent reminders for tenants
- **Backup & restore** — export your ledger as a file, restore on any device
- **App lock** — fingerprint/PIN protection for your ledger
- **English & Hindi**, light/dark themes

## Privacy

Your ledger lives only on your device. The app collects anonymous usage and crash data (Firebase Analytics/Crashlytics) to catch bugs — never financial figures or anything you type into the app. You can turn this off anytime in **Settings → Privacy**.

See the [Privacy Policy](https://rentkhata.valgravia.com/#privacy) and [Terms](https://rentkhata.valgravia.com/#terms).

## Tech stack

Flutter · Riverpod · Drift (SQLite) · go_router · pdf/printing · flutter_local_notifications · Firebase Analytics + Crashlytics (opt-out)

## Getting started

### Prerequisites

- Flutter (stable channel)
- Android SDK / a connected device or emulator

### Build

```sh
git clone https://github.com/Shanu-Kumawat/RentKhata.git
cd RentKhata
flutter pub get
```

The app uses Firebase for optional analytics/crash reporting. The config file is not committed — copy the example and fill it from your own Firebase project (or run `flutterfire configure`):

```sh
cp android/app/google-services.json.example android/app/google-services.json
```

Then:

```sh
flutter run
```

### Release builds

Release signing is intentionally untracked. Maintainers need an upload keystore plus `android/key.properties`:

```properties
storePassword=...
keyPassword=...
keyAlias=...
storeFile=/absolute/path/to/keystore.jks
```

```sh
flutter build appbundle
```

## Project structure

```
lib/
├── core/           # theme, utils, extensions
├── domain/         # entities and business rules
├── data/           # Drift database + repositories
├── application/    # Riverpod providers/state
├── presentation/   # screens, widgets, router
└── services/       # notifications, backup, PDF, analytics, etc.
```

## Localization

Strings live in `lib/l10n/app_en.arb` and `lib/l10n/app_hi.arb`. Add new keys to both files, then regenerate:

```sh
flutter gen-l10n
```

## Contributing

Bug reports and pull requests are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md). For security issues, see [SECURITY.md](SECURITY.md).

## License

Source code is licensed under the [MIT License](LICENSE). The "RentKhata" name, logo, and branding are not part of that license and remain the property of Valgravia.
