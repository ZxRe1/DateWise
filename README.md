# DATEWISE — Date & Time Calculator

Android app built with Flutter + Dart (Material Design 3). Fully offline, no account, no backend.

- Package ID: `com.lipu.datewise` · Version: `1.0.0+1`
- minSdk 24 (Android 7.0) · targetSdk / compileSdk 36 (Android 16)
- Primary color `#2563EB` · Light / Dark / System · Indonesia / English
- One dependency: `shared_preferences` (history + settings stored locally)

## Features

Age Calculator, Date Difference, Add Days, Subtract Days, Countdown, Days Between
(shows both exclusive and inclusive counts), Week Calculator, Month Calculator
(real calendar months, never "1 month = 30 days"). Plus History, date picker,
Copy Result, Clear, input validation, leap-year support, DD/MM/YYYY and MM/DD/YYYY.

## Requirements

- Flutter 3.27 or newer (Dart 3.5+)
- Android SDK with platform 36 and JDK 17 (Android Studio bundles both)

## Run checks and tests

```bash
flutter pub get
flutter analyze
flutter test
```

## Build the APK

```bash
flutter pub get
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

Smaller per-CPU APKs: `flutter build apk --release --split-per-abi`

If Gradle complains about missing platform files, run this once in the project folder
(it only adds what is missing and keeps the existing files):

```bash
flutter create . --project-name datewise --org com.lipu --platforms android
```

### Signing

The release build is signed with the debug key so it installs right away.
Before publishing, create your own keystore and set it in `android/app/build.gradle`.

## Project layout

```
lib/
  main.dart
  models/    calc_type.dart, history_entry.dart
  services/  date_calc.dart (pure date math), app_state.dart (settings + history)
  utils/     constants.dart, date_format.dart, l10n.dart
  pages/     shell, home, calculator, history, settings, about
  widgets/   calc_tile.dart, date_field.dart
test/        date_calc_test.dart, date_format_test.dart
```

## Calculation rules

- Dates are date-only and use UTC internally, so daylight-saving never shifts a day.
- Months = the largest number of whole calendar months that still fits before the end date;
  a month-end start is clamped (31 Jan + 1 month = 28/29 Feb).
- Days Between: exclusive = end date not counted, inclusive = both dates counted.
- Valid year range is 1–9999.
