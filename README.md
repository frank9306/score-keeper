# ScoreKeeper

ScoreKeeper is a simple Flutter scoreboard app for two players or teams. It is designed for casual games such as billiards, badminton, table tennis, and other score-based activities.

## Screenshot

![ScoreKeeper screenshot](docs/screenshot.png)

## Features

- Two-player scoreboard
- Portrait layout: players stacked vertically
- Landscape layout: players shown side by side
- Add or subtract one point
- Reset both scores
- Scores never go below zero
- Custom Android launcher icon

## Requirements

- Flutter 3.x
- Dart 3.x
- Android SDK
- Android Studio or another Android toolchain

## Getting Started

Install dependencies:

```powershell
flutter pub get
```

Run the app on a connected Android device or emulator:

```powershell
flutter run
```

## Verification

Run static analysis:

```powershell
flutter analyze
```

Run widget tests:

```powershell
flutter test
```

## Build APK

Build a release APK:

```powershell
flutter build apk --release
```

The release APK will be generated at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Project Structure

```text
lib/main.dart          Main app UI and scoring logic
test/widget_test.dart  Widget tests
android/               Android project files
```

## Notes

The release build currently uses Flutter's default debug signing configuration. Configure a production signing key before publishing to an app store.
