# RentKhata

Offline-first rent ledger for Indian landlords. Track properties, tenants, bills, electricity meters, deposits, and payments right on your phone, with no account and no internet required.

**Website & policies:** [rentkhata.valgravia.com](https://rentkhata.valgravia.com/)

## Features

- **Properties, rooms & tenants:** organize your rentals, security deposits, family members, and KYC documents
- **Date-to-date billing cycles:** flexible cycles that match each tenant's real move-in date (for example, 15th to 14th)
- **Electricity meter billing:** enter previous and current meter readings, attach meter photos, and auto-calculate charges at your custom per-unit rate
- **PDF invoices, receipts & UPI QR:** generate clean invoices with scannable UPI QR codes, payment receipts, khata statements, and move-out settlement papers
- **Payment tracking:** record partial and full payments with complete audit history
- **Expenses & net profit:** log maintenance and repair costs and see your financial-year net profit
- **Smart reminders & templates:** local notifications for due dates and overdue bills, plus editable WhatsApp/SMS templates in English and Hindi
- **Backup & restore:** export your entire ledger as a single local ZIP file and restore on any device
- **App lock:** optional fingerprint/PIN protection
- **English & हिन्दी:** full bilingual interface with Light and Dark themes

## Privacy

Your ledger lives only on your device. The app collects anonymous usage and crash data (Firebase Analytics/Crashlytics, with Advertising ID disabled) to catch bugs, never financial figures or anything you type into the app. You can turn this off anytime in **Settings -> Privacy**.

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

Firebase config is intentionally untracked. Copy the example config (or drop in your own `google-services.json` from Firebase Console):

```sh
cp android/app/google-services.json.example android/app/google-services.json
```

Then run:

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
flutter build appbundle --release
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

Bug reports and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md). For security issues, see [SECURITY.md](SECURITY.md).

## License

Source code is licensed under the [MIT License](LICENSE). The "RentKhata" name, logo, and branding are not part of that license and remain the property of Valgravia.
