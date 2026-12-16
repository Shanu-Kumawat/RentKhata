# RentKhata AI Agent & Developer Guide

Welcome, Agent! This guide serves as the single source of truth for architecture, design standards, patterns, and workflows in the **RentKhata** codebase. Read this file carefully before implementing or modifying features.

---

## 1. Project Overview

**RentKhata** is an offline-first rental management app designed for Indian property owners and landlords. Key capabilities:

- Multi-property & room management with real-time occupancy status.
- Tenant lifecycle tracking, Aadhar/KYC records, and move-in/move-out workflows.
- Custom anniversary billing cycles (e.g. 15th-to-14th billing) with 31st month-end and leap-year clamping.
- Smart billing reminders (upcoming, due today, overdue, deposit settlement).
- Biometric App Lock & local SQLite reactive storage.

---

## 2. Tech Stack & Architecture

- **Language & Framework**: Dart 3.x / Flutter 3.x (Android & iOS).
- **Architecture**: Domain-Driven Design (DDD):
  - `lib/domain/`: Pure business entities, value objects, and repository contracts (zero Flutter/UI dependencies).
  - `lib/data/`: Drift schemas, DAOs, database migrations, and repository implementations.
  - `lib/application/`: Riverpod providers and application business logic.
  - `lib/presentation/`: UI screens, bottom sheets, reusable widgets, and router configurations.
  - `lib/services/`: System integrations (biometrics, PDF generation, image compression, SMS/WhatsApp notifications).
- **State Management**: [Riverpod 2.x](https://pub.dev/packages/flutter_riverpod) using code generation (`@riverpod`, `riverpod_generator`).
- **Database**: [Drift](https://pub.dev/packages/drift) (SQLite reactive layer).
- **Routing**: [GoRouter](https://pub.dev/packages/go_router) declared in `lib/presentation/router/app_router.dart`.
- **Localization**: Flutter `gen-l10n` (`lib/l10n/app_en.arb`, `lib/l10n/app_hi.arb`).
- **Icons**: [Phosphor Icons](https://pub.dev/packages/phosphoricons_flutter) (`phosphoricons_flutter`).
- **Animations**: `flutter_animate` & custom ticker/spring animation wrappers.

---

## 3. Design System & UI Standards

RentKhata uses a grounded fintech design system with **Light & Dark modes** (`AppTheme`: `system`, `light`, `dark`) paired with selectable color palettes (`AppColorPalette`):

1. **Monochrome Ink (`ink`)**: Warm off-white (`#F7F7F5`) / charcoal ink (`#18181B`) in Light; graphite (`#111113`) / soft off-white (`#F4F4F5`) in Dark.
2. **Deep Teal (`teal`)**: Neutral stone (`#F7F9F8`) / petrol teal (`#0F766E`) in Light; dark charcoal (`#101313`) / luminous teal (`#2DD4BF`) in Dark.
3. **Warm Khata (`khata`)**: Ledger paper (`#FAF9F6`) / heritage forest (`#1B4332`) in Light; warm obsidian (`#121110`) / muted sage (`#52B788`) in Dark.

---

### A. Dynamic Colors & Theming (`app_colors.dart`)

> [!CAUTION]
> **NEVER hardcode static colors** (e.g., `Colors.white` on primary buttons or raw `Colors.grey`/`Colors.red`). Always use semantic tokens so Light, Dark, and all palette presets maintain WCAG contrast.

Always use the **`BuildContext` extension** or `Theme.of(context).colorScheme`:

```dart
import 'package:rent_khata/core/theme/app_colors.dart';

// Brand & Surface
context.primaryColor       // Dynamic palette primary CTA color
context.onPrimaryColor     // Contrast-safe foreground on top of primaryColor
context.surfaceColor       // Card / elevated surface background
context.canvasColor        // Page scaffold canvas background
context.outlineBorder      // Hairline border

// Typography Contrast
context.headingColor       // High-contrast text
context.textMuted          // Muted secondary text

// Dynamic Status & Financial Colors
context.errorColor         // Overdue / Danger (Crimson in Light, Coral in Dark)
context.errorContainer     // Subtle tint background for error badges
context.successColor       // Paid / Active (Forest Emerald in Light, Mint in Dark)
context.successContainer   // Subtle tint background for success badges
context.warningColor       // Pending / Due Soon (Ochre in Light, Honey Amber in Dark)
context.warningContainer   // Subtle tint background for warning badges
context.infoColor          // Notice / Info (Deep Sky in Light, Soft Sky in Dark)
context.infoContainer      // Subtle tint background for info badges
```

---

### B. Standardized 5-Tier Typography (`app_typography.dart`)

RentKhata pairs **Plus Jakarta Sans** (headings & display totals) with **Inter** (UI, body, numbers).

> [!IMPORTANT]
> **NEVER write raw `TextStyle(...)`**. Always use `context.text...` or `AppTypography`:

```dart
import 'package:rent_khata/core/theme/app_typography.dart';

// L1: Big Financial Figures / Hero Numbers (Plus Jakarta Sans 28px w800)
Text('₹45,000', style: context.textHero)

// L2: Page & Section Headers (Plus Jakarta Sans 20px w700)
Text('Attention Needed', style: context.textSectionTitle)

// L3: Card & Row Titles (Inter 15px w600)
Text('Room 101 - Rahul Sharma', style: context.textCardTitle)

// L4: Subtitles & Helper Text (Inter 13px w400, automatically muted)
Text('Rent cycle ends in 3 days', style: context.textBody)
Text('Electricity reading updated', style: context.textBodyMedium)

// L4: Small Metadata & Timestamps (Inter 12px w500, automatically muted)
Text('Due on 15 Aug 2026', style: context.textCaption)

// L5: Uppercase Tags & Badges (Inter 10.5px/11.5px w700 tracking)
Text('COLLECTED THIS MONTH', style: context.textOverline)
Text('PAID', style: context.textBadge.copyWith(color: context.successColor))
```

**Golden Rule for Text Hierarchy:**

- Primary Titles ➔ `context.textCardTitle` / `context.textSectionTitle` (uses `headingColor`)
- Secondary Descriptions ➔ `context.textBody` / `context.textCaption` (uses `textMuted`)

---

### C. Phosphor Icons (`phosphoricons_flutter`)

> [!IMPORTANT]
> **Do NOT use Material `Icons.*`**. Use `PhosphorIcons.*` across all UI.

Common icon mappings:

- Navigation: `PhosphorIcons.caretRight`, `PhosphorIcons.arrowRight`, `PhosphorIcons.arrowLeft`
- Financial: `PhosphorIcons.wallet`, `PhosphorIcons.receipt`, `PhosphorIcons.currencyInr`
- Entities: `PhosphorIcons.buildings`, `PhosphorIcons.door`, `PhosphorIcons.user`, `PhosphorIcons.userPlus`
- Utilities: `PhosphorIcons.lightning`, `PhosphorIcons.drop`, `PhosphorIcons.wrench`, `PhosphorIcons.house`
- Actions: `PhosphorIcons.pencilSimple`, `PhosphorIcons.trash`, `PhosphorIcons.shareNetwork`, `PhosphorIcons.phone`
- Status: `PhosphorIcons.check`, `PhosphorIcons.checkCircle`, `PhosphorIcons.hourglass`, `PhosphorIcons.warning`

---

## 4. Engineering Rules & Best Practices

### Rule 1: Code Generation Workflow

Whenever modifying Riverpod `@riverpod` providers or Drift tables/schemas:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Rule 2: Safe Contexts & Asynchronous Navigation

Invalidating Riverpod providers during route mutations unmounts active screen contexts. **Never** show dialogs or navigate on an unmounted local context after an `await`. Use the global navigator key:

```dart
import 'package:rent_khata/presentation/router/app_router.dart';

final safeContext = rootNavigatorKey.currentContext;
if (safeContext == null || !safeContext.mounted) return;
```

### Rule 3: Localization (l10n)

Never hardcode user-facing strings. Add English templates to `lib/l10n/app_en.arb` and Hindi to `lib/l10n/app_hi.arb`, then run:

```bash
flutter gen-l10n
```

Access via `AppLocalizations.of(context)!.stringKey`.

### Rule 4: Defensive UI & Layout Overflow Prevention

- Always wrap scrollable forms or sheets in `SingleChildScrollView` or `ListView`.
- Bottom sheet columns must set `mainAxisSize: MainAxisSize.min`.
- All tenant, property, and room titles must include `overflow: TextOverflow.ellipsis` and `maxLines: 1` (or `2`).
- Format all currency figures using `formatCurrency(amount)` from `lib/core/utils/currency_formatter.dart`.

### Rule 5: Verification Checklist Before Completion

Before marking any task complete:

1. `flutter analyze` must pass with **0 errors and 0 warnings**.
2. `flutter test` must pass **all unit & widget test suites**.

---

## 5. Anniversary Billing Engine (`BillingCycleService`)

RentKhata uses **anniversary move-in billing cycles**, not standard calendar months:

- If a tenant moves in on **August 15**, their cycle is **Aug 15 – Sep 14** (Cycle 1), **Sep 15 – Oct 14** (Cycle 2).
- **Month-End Clamping & Anchor Recovery**:
  - A tenant moving in on **Jan 31** gets **Jan 31 – Feb 28** (or Feb 29 in leap year).
  - In March, the engine automatically **recovers the 31st anchor** ➔ **Mar 31 – Apr 29**.
  - In April (30 days), it clamps to **Apr 30 – May 30**, then recovers to **May 31**.
- Always use `BillingCycleService.fromMoveIn(moveInDate)` or `BillingCycleService.getCycleForDate(...)` when calculating rent periods or due dates. Never calculate dates with naive `DateTime(year, month + 1, day)`.

---

## 6. The 4-Layer Data Pipeline (Adding / Modifying Database Fields)

When adding or modifying any entity field (e.g. adding a field to `Tenant` or `Room`), you **MUST** update all 4 layers in order:

```
[1. Domain Entity] ──> [2. Drift Table Schema] ──> [3. Repository Impl] ──> [4. Build Runner]
(lib/domain/entities)   (lib/data/database/tables)  (lib/data/repositories)  (build_runner code-gen)
```

1. **Domain Entity** (`lib/domain/entities/<entity>.dart`): Add the field to the `@freezed` class.
2. **Drift Table Schema** (`lib/data/database/tables/<entity>_table.dart`): Add column definition (e.g. `TextColumn get secondaryPhone => text().nullable()();`).
3. **Repository Implementation** (`lib/data/repositories/<entity>_repository_impl.dart`):
   - Update `_entityToDomain(...)` to map the Drift column to the domain entity.
   - Update `_domainToCompanion(...)` or insert/update queries to persist the field.
4. **Regenerate Code**:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

---

## 7. Riverpod State Management & Invalidation Rules

RentKhata combines **reactive Drift stream providers** with **computed / family providers**:

- **Auto-Updating Streams**: Providers like `propertiesStreamProvider`, `billsStreamProvider`, and `allRoomsStreamProvider` listen directly to Drift SQLite streams and auto-emit on database writes.
- **Explicit Invalidation**:
  - When performing complex mutations (e.g. adding a bill, moving out a tenant, deleting a property), invalidate related computed providers to prevent stale UI:
    ```dart
    ref.invalidate(dashboardSummaryProvider);
    ref.invalidate(unpaidBillsProvider);
    ref.invalidate(roomDetailProvider(roomId));
    ref.invalidate(tenantDetailProvider(tenantId));
    ```
  - For screens with `AsyncValue` data, always use `.when(data: ..., loading: ..., error: ...)` to handle loading and error states gracefully.

---

## 8. Electricity & Utility Billing Calculation Rules

- **Separate Invoices**: In RentKhata (v6+), rent, electricity, water, and maintenance are issued as distinct `BillType` entities (`BillType.rent`, `BillType.electricity`, etc.).
- **Meter Reading Validation**:
  - `electricityCurrReading >= electricityPrevReading`.
  - `unitsConsumed = electricityCurrReading - electricityPrevReading`.
  - `electricityCharges = unitsConsumed * electricityRateAtBilling`.
- **Payment Lifecycle**: `BillStatus.draft` ➔ `BillStatus.sent` ➔ `BillStatus.partial` / `BillStatus.paid` (or `BillStatus.overdue` if `now > dueDate` and `pendingAmount > 0`).
- Total bill amount must equal `paidAmount + pendingAmount`.
