# Office Drinks Manager

An offline-first Flutter app for managing drinks and snacks stocked in an office
and sold to coworkers: track products with barcode and photo, sell a unit at a
time, keep a sale history, and see inventory and profit totals at a glance.

Dart package name: `owner_storage`. Display name: **Office Drinks Manager**.

## Features

- **Product list** with photo, name, selling price and stock, plus a **Low
  stock** badge under 5 units and an **Out of stock** badge at zero. The barcode
  and the buy price are deliberately not on the row — they are reference data,
  and they live in the sell popup instead.
- **Dashboard**: total products, inventory value (`Σ buy × qty`), potential
  revenue (`Σ sell × qty`) and potential profit (`Σ (sell − buy) × qty`).
- **Realtime search** by name or barcode. The dashboard keeps describing the
  whole inventory while the list is filtered.
- **Scan to open** from the button docked at the centre of the bottom bar: a
  stocked barcode goes straight to that product's detail screen. A code that is
  not stocked narrows the list instead and offers to create it, barcode
  prefilled. Typing in the search field still filters by name or barcode.
- **Adding stock takes four fields**: a photo, a name, what it cost and how
  many. Nothing else — barcode scanning (`mobile_scanner`), a photo from the
  camera or the gallery (`image_picker`), and an **input date** that defaults to
  today and stays editable. What to *charge* is not asked for here; see
  **Pricing** below.
- **Restocking**: scanning a barcode that is already stocked adds a **new
  batch** to that product. Its photo and name are shown but not editable — a
  restock changes how much is in the cupboard, never what the thing is — and the
  buy price is recommended from the last batch bought, so usually only the
  quantity has to be typed. Every batch of a product shows as one row on the
  home screen.
- **Pricing** happens on the detail screen, through **Set price**: type đồng or
  a markup percentage and the other follows, computed against what the stock on
  hand actually cost. Until then the product reads **Not priced** and cannot be
  sold.
- **Product detail**: scanning a stocked barcode opens it — photo, barcode,
  **average cost** (weighted by the units still on hand), sell price, markup and
  total stock, above the batch list. Each batch shows its input date, buy price
  and quantity, and is editable; batches can be added and removed here.
- **Swipe to delete** with a confirmation dialog. Past sales are kept.
- **Sell** through a confirmation dialog that opens on the batch which sells
  next — oldest input date first — with a picker when more than one is stocked.
  Below it sits the chosen batch's full detail (photo, barcode, buy price, list
  price, stock, input date), a quantity picker (− / + buttons or type the
  number) and an editable **price per item**, seeded with the product's sell
  price. It shows the resulting total and margin — computed against the chosen
  batch's cost — refuses anything that batch cannot cover, and allows discounts,
  sales at cost and outright giveaways, flagging the loss in red.
- **Undo a sale** from the toast shown right after it, or from any row in the
  sale history. The units go back into stock and the row disappears.
- **Sale history**, newest first, with quantity, unit price, total and profit.
- Material 3, light and dark, responsive from phone to tablet.
- English and Vietnamese; prices in Vietnamese đồng (`15.000 ₫`).

## Requirements

- Flutter **3.44.3** or newer (Dart 3.12.2). This repo is set up for `fvm`; the
  SDK lives at `~/fvm/versions/stable`.
- Xcode with an iOS 15+ deployment target, CocoaPods.
- Android SDK, `minSdk 24` (the Flutter default), `compileSdk 36`.

Every command below assumes `fvm flutter` / `fvm dart`. Without fvm, use plain
`flutter` / `dart` from a matching SDK — the Dart on your `PATH` must be the one
that ships with this Flutter version, not a separately installed Dart.

## Setup

### 1. Install dependencies

```bash
fvm flutter pub get
```

The resolved versions are deliberate. `freezed 3.2.5` and
`objectbox_generator 5.3.2` both require `analyzer < 11`, while `build_runner`
2.15.2+ requires `analyzer >= 13.3`, so `build_runner` is pinned to `2.15.1` in
`pubspec.yaml`. Do not "upgrade" it without first checking that freezed and the
ObjectBox generator have caught up, or code generation will stop resolving.

### 2. Generate localizations

```bash
fvm flutter gen-l10n
```

Reads `lib/l10n/app_en.arb` and `lib/l10n/app_vi.arb` and writes
`lib/l10n/gen/`. Because `generate: true` is set under `flutter:` in
`pubspec.yaml`, this also runs automatically as part of `flutter run` and
`flutter build`.

### 3. Generate ObjectBox, freezed and JSON code

```bash
fvm dart run build_runner build
```

This single pass runs all three generators:

- **objectbox_generator** → `lib/objectbox.g.dart` and `lib/objectbox-model.json`
- **freezed** → `*.freezed.dart` next to each model, state and failure type
- **json_serializable** → `*.g.dart` for `Product` and `Sale`

Watch mode while developing:

```bash
fvm dart run build_runner watch
```

If a previous run left stale output behind:

```bash
fvm dart run build_runner clean && fvm dart run build_runner build
```

> `--delete-conflicting-outputs` was removed in build_runner 2.15 and is now
> ignored with a warning; `build_runner clean` replaces it.

**Keep `lib/objectbox-model.json` in version control.** It records the IDs and
UIDs assigned to every entity and property. Deleting it makes ObjectBox treat
existing columns as new ones, which loses data on already-installed devices.

### 4. Run

```bash
fvm flutter run                      # first available device
fvm flutter run -d <device-id>       # pick one; see `fvm flutter devices`
```

For iOS, CocoaPods runs automatically. To do it by hand:

```bash
cd ios && pod install && cd ..
```

### 5. Flavors

Two build variants, selected with `--flavor`:

| | dev | prod |
|---|---|---|
| Android package | `ink.tb.officedrinks.dev` | `ink.tb.officedrinks` |
| iOS bundle ID | `ink.tb.officedrinks.dev` | `ink.tb.officedrinks` |
| Launcher name | Drinks Dev | Office Drinks Manager |
| In-app marker | **DEV** chip in the app bar | none |

Because the identifiers differ, the two install **side by side** with separate
ObjectBox stores and photo directories — testing a restock never touches real
stock.

```bash
fvm flutter run --flavor dev                   # on-device debugging
fvm flutter build apk --release --flavor prod
fvm flutter build ios --release --flavor prod --no-codesign
```

To *distribute* rather than just build, use the fastlane lanes below — they set
the version and build number for you.

In VS Code the **Drinks (dev)** launch configuration passes `--flavor dev` for
you, so pressing F5 always debugs the dev build. **Drinks (dev) release** and
**Drinks (prod) release** do the same in release mode.

### Testing on a real device

A debug build is JIT-compiled and several times slower than what ships, so it
says nothing about how the app actually feels. To put a real build on a phone
without going near TestFlight:

```bash
fvm flutter run --release --flavor dev -d <device-id>
```

Press `q` when it launches. **The app stays installed** — quitting only detaches
the terminal, and it then opens from the home screen with the Mac asleep.

If `flutter run` cannot reach the device (wireless pairing sometimes will not
take a release install), build and install in two steps instead:

```bash
fvm flutter build ios --release --flavor dev
xcrun devicectl list devices                 # note the Identifier column
xcrun devicectl device install app --device <identifier> \
  build/ios/iphoneos/Runner.app
```

Note that `devicectl` takes its **own** device identifier, which is not the UDID
`flutter devices` prints. `flutter install --use-application-binary` does not
work here: on iOS it expects an `.ipa`, not the `.app` that `flutter build ios`
produces.

Signing is automatic, using `DEVELOPMENT_TEAM` from the Xcode project. The first
release build on a new phone may need Xcode to register the device once — open
`ios/Runner.xcworkspace`, pick the **dev** scheme and the device, and hit Run.

> A development-signed build **expires** with its provisioning profile: about a
> year on a paid Apple Developer account, seven days on a free one. After that
> it refuses to launch until reinstalled. TestFlight builds last 90 days and do
> not have this problem, which is the reason to use TestFlight once other people
> are involved.

A build made *without* `--flavor` resolves to **dev** (`AppFlavor.fromName`
treats an absent name as dev). That is the safe direction to guess: a forgotten
flag can never dress a build up as production. `flutter test` therefore runs as
dev with no extra setup.

The first iOS dev build registers a new App ID (`…​.dev`) — with automatic
signing Xcode does this for you, provided your team allows it.

### 6. Tests

```bash
fvm flutter test
```

121 tests, covering the parts whose failure modes are not obvious from reading
them: the `SchemaMigration` split rules, `StockedProduct`'s weighted average
cost and `pricingBasis` fallback, `Pricing`'s two-way markup conversions, the
sell and pricing dialogs, `InventorySummary`'s priced-subset arithmetic, and the
compensation behaviour in `SellProductUseCase` / `UndoSaleUseCase`.

Two of those exist because the bug they describe shipped: **restocking a scanned
barcode adds a batch to the existing product** rather than trying to create a
second one under a barcode that is already taken, and **an unpriced product
leaves the stock untouched when the sale is refused**.

## Releasing

Two fastlane lanes ship the **prod** flavor:

```bash
bundle install                     # once

bundle exec fastlane doctor        # what is configured, builds nothing
bundle exec fastlane ios beta      # → TestFlight
bundle exec fastlane android beta  # → Firebase App Distribution
```

Both read the version from `pubspec.yaml` (`version: 1.0.0+1` → **1.0.0**), so
that file is the only place a version number is written.

The **iOS build number is asked of TestFlight**, not taken from `pubspec.yaml`:
App Store Connect rejects a build number it has already seen, so a value fixed
in the repo works exactly once. Each upload is one past the highest already on
the 1.0.0 train. Android has no such rule, so it uses the `pubspec.yaml` build
number unless you pass `BUILD_NUMBER=n` or `build_number:n`.

Release notes are optional. Passing them makes the iOS lane wait for Apple to
finish processing, because notes can only be attached to a processed build:

```bash
bundle exec fastlane ios beta changelog:"Batch editing and average cost"
bundle exec fastlane android beta release_notes:"Batch editing and average cost"
```

### One-time setup

**Credentials.** Copy `fastlane/.env.example` to `fastlane/.env` and fill it in.
It is git-ignored, and it documents where each value comes from. iOS
authenticates with an **App Store Connect API key** rather than an Apple ID, so
two-factor prompts never interrupt a release; Android uses a **service account**
with the *Firebase App Distribution Admin* role.

**App records.** `upload_to_testflight` fails with *"No suitable application
records were found"* until an App Store Connect app exists for
`ink.tb.officedrinks`. On the Firebase side, register an Android app under the
same identifier to get the app id. Firebase App Distribution needs **no
`google-services.json` and no Firebase SDK** — it uploads by app id; the SDK is
only for in-app update prompts.

**Android signing keystore.** Create it once and do not lose it — it is what
lets a tester upgrade in place rather than uninstall:

```bash
keytool -genkey -v -keystore ~/upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Then copy `android/key.properties.example` to `android/key.properties` and point
it at the file.

`android/app/build.gradle.kts` falls back to the **debug** key when
`key.properties` is absent, so a fresh clone can still run a release build. That
fallback is a local convenience and would be a trap for a release — the debug
keystore lives in `~/.android/` and differs per machine, so builds signed with
it cannot upgrade one another. The `android beta` lane therefore refuses to run
without a real keystore.

`fastlane doctor` reports which of these are still missing.

## Platform notes

### Android

`android/app/src/main/AndroidManifest.xml` declares `CAMERA`, and marks the
camera hardware as **not** required so the app still installs on devices without
one — products can be added without a barcode and without a photo. Reading the
gallery needs no storage permission: `image_picker` uses the system photo
picker.

### iOS

The deployment target is **15.0**, in both `ios/Podfile` and
`ios/Runner.xcodeproj/project.pbxproj`. This is not optional —
`objectbox_flutter_libs` ships ObjectBox Swift, whose podspec declares
`platform :ios, '15.0'`. Lowering it breaks `pod install`.

`ios/Runner/Info.plist` carries `NSCameraUsageDescription`,
`NSPhotoLibraryUsageDescription`, and `CFBundleLocalizations` listing `en` and
`vi`. Without that last key iOS never reports a Vietnamese locale to Flutter and
the app would always start in English.

## Architecture

Feature-first, Clean Architecture, one cubit per screen.

```
lib/
  main.dart                       bootstrap: DI → database → app, or an error screen
  objectbox.g.dart                GENERATED
  l10n/                           ARB sources + GENERATED AppLocalizations
  core/
    constants/                    low-stock threshold, directory names, image limits
    database/                     ObjectBox store lifecycle, hot-restart safe
    di/                           get_it registrations
    error/                        sealed AppFailure + its localisation
    router/                       go_router configuration and route paths
    services/                     image storage and image picking
    theme/                        Material 3 light and dark
    utils/                        đồng and date formatting
    widgets/                      confirm dialog, empty state, error view
  features/
    products/{data,domain,presentation}
    sales/{data,domain,presentation}
```

**Domain** holds immutable freezed entities (`Product`, `Sale`,
`InventorySummary`), repository interfaces, pure validators, and the one use case
that spans both features (`SellProductUseCase`).

**Data** holds the ObjectBox entities, mappers, data sources and repository
implementations. ObjectBox needs mutable classes with a settable `int id`, which
freezed cannot express — hence the separate persistence models and the mappers
between them.

**Presentation** holds cubits, freezed states, pages and widgets. Widgets render
state and raise intents; no business logic lives in them.

### Decisions worth knowing

- **Product images** are stored in `<documents>/product_images/` and only the
  *file name* is written to the database. Absolute paths must never be
  persisted: iOS relocates the app container on every install and update, which
  would silently invalidate them.
- **Sales are denormalised.** A `Sale` copies the product's name, barcode, photo
  and both prices. History has to stay readable — and its profit figures
  accurate — after the product is renamed, repriced or deleted. This is also
  what makes a per-sale price override free: a discount is recorded on the sale
  and **never** repriced onto the product, so the card and the dashboard keep
  showing the list price.
- **Products and batches are separate tables.** A `Product` is what is sold —
  barcode, name, photo, sell price, markup. A `Batch` is one purchase of it —
  buy price, quantity, input date. Restocking adds a batch rather than
  overwriting the last one, so the cost history survives, and a product holds
  exactly one sell price by construction. `StockedProduct` pairs them for the
  screens. Stock leaves oldest-input-date first (FIFO).
- **A product may exist without a price.** `Product.sellPrice` is nullable:
  scanning a delivery in captures what is known while standing in front of it,
  and what to charge is a separate decision made later with the cost in view.
  `Product.isPriced` is the single definition, and an unpriced product cannot be
  sold — refused in `SellProductUseCase` *before* the stock decrement, so a
  refusal never leaves stock reduced for a sale that did not happen. The sell
  buttons disable too, but that is the courtesy, not the guarantee.
  - Nullability here is a Dart concern only. ObjectBox matches properties by
    name and its stored model has no notion of it, so `sellPrice` kept its
    property id and its data, and `SchemaMigration` stays at version 2.
  - The dashboard's potential revenue and profit are computed over the **priced
    subset only**, against a separate cost accumulator. Subtracting the whole
    inventory value from a revenue that unpriced stock could never contribute to
    would report a loss for merely scanning something in. `unpricedCount` exists
    so the figures can say what they leave out.
- **Average cost is weighted by the units still left**, not by everything ever
  bought, so `averageBuyPrice × totalQuantity` equals the inventory value the
  dashboard shows. It returns 0 rather than NaN when stock runs out.
- **The split is migrated, not assumed.** Before this change one product row
  *was* a batch. `SchemaMigration` collapses rows sharing a barcode into one
  product with N batches, taking identity from the most recently stocked row,
  guarded by a `schemaVersion` row so it runs exactly once. The pre-split
  columns stay on `ProductEntity` on purpose — deleting a property makes
  ObjectBox drop the column and the data with it.
- **The markup percentage is stored, not derived.** Rounding the sell price to
  whole đồng means a re-derived percentage can drift from what was typed, so
  `Pricing` owns both conversions and the entered value is persisted.
- **Stock decrements run inside a transaction.** The read-check-write in
  `decrementQuantity` happens in one ObjectBox write transaction, so concurrent
  sales cannot drive stock below zero. Recording the sale is a second write; if
  it fails, the decrement is compensated.
- **Undo deletes the sale row** rather than marking it reverted — "undo" means
  it never happened, and an office drinks list is not an audit log.
  `UndoSaleUseCase` mirrors `SellProductUseCase` exactly: stock first, history
  second, stock rolled back if the history write fails. Undo is refused when
  the product has since been deleted, because there is no stock to restore.
- **No `permission_handler`.** `mobile_scanner` and `image_picker` request
  camera and photo access natively. Refusals surface as
  `MobileScannerErrorCode.permissionDenied` and `PlatformException` codes, are
  mapped to `AppFailure` cases, and are shown as an explanation the user can act
  on rather than a crash.
- **The database is allowed to fail.** If the store cannot be opened, `main`
  shows a retry screen instead of a black one.

## Troubleshooting

**`version solving failed` after changing dependencies** — check that
`build_runner` is still on 2.15.1. See step 1.

**`The current Dart SDK version is 3.9.3`** — a different Dart is first on your
`PATH`. Use `fvm dart run build_runner build`, or the `dart` inside your Flutter
SDK's `bin/`.

**Generated files missing after pulling changes** — rerun steps 2 and 3.

**`pod install` fails on the deployment target** — confirm `ios/Podfile` says
`platform :ios, '15.0'` and that `IPHONEOS_DEPLOYMENT_TARGET` is `15.0` in all
three configurations of `project.pbxproj`.
