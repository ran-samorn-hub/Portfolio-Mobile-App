# Portfolio App

A modern Flutter portfolio app.

| | |
|---|---|
| **Framework** | Flutter 3.38 (stable) |
| **Dart** | ^3.10.7 |
| **Platforms** | Android, iOS, macOS, Linux, Windows, Web |
| **State management** | GetX |

## Feature

Design screenshots live in the [`Design`](Design) folder:

| Home | Projects |
|:---:|:---:|
| ![Home](Design/home.png) | ![My Projects](Design/my_project.png) |

| About Me | Contact Me |
|:---:|:---:|
| ![About Me](Design/about_me.png) | ![Contact Me](Design/contact_me.png) |
| ![Contact Me](Design/messaging.png)

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.38 or later
- Platform toolchains for the target(s) you want to build for:
  - **Android:** Android SDK + a device or emulator
  - **iOS:** macOS with Xcode
  - **macOS:** macOS with Xcode
  - **Windows:** Windows with Visual Studio build tools
  - **Linux:** Ninja, CMake, and GTK 3 dev packages

### Setup

1. Verify your toolchain:

   ```bash
   flutter doctor
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the app on a connected device or emulator:

   ```bash
   flutter run
   ```

4. Run the tests:

   ```bash
   flutter test
   ```

## Building for each platform

All builds are run from the repository root. See the [Flutter deployment docs](https://docs.flutter.dev/deployment) for details on signing and store submission.

| Platform | Command | Output |
|:---|:---|:---|
| Android (APK) | `flutter build apk --release` | `build/app/outputs/flutter-apk/app-release.apk` |
| Android (AAB) | `flutter build appbundle` | `build/app/outputs/bundle/release/app-release.aab` |
| iOS | `flutter build ipa` | Xcode archive / `.ipa` |
| macOS | `flutter build macos --release` | `build/macos/Build/Products/Release/` |
| Web | `flutter build web --release` | `build/web/` (static site) |
| Windows | `flutter build windows --release` | `build/windows/x64/runner/Release/` |
| Linux | `flutter build linux --release` | `build/linux/x64/release/bundle/` |

Notes:

- **Android:** a configured signing keystore is required for release AABs.
- **iOS:** after `flutter build ipa`, archive and export with Xcode Organizer or `xcodebuild` to produce the final `.ipa`.
- **Web:** the output of `build/web/` can be deployed to any static host.

## Tech stack

- [GetX](https://pub.dev/packages/get) — state management and navigation
- [url_launcher](https://pub.dev/packages/url_launcher) — opening external links
- [Cupertino Icons](https://pub.dev/packages/cupertino_icons) — iOS-style icons

## Project structure

- `lib/` — Application source code
- `Design/` — Screenshots of the app design
- `test/` — Unit and widget tests
- `android/`, `ios/`, `macos/`, `linux/`, `windows/`, `web/` — Platform-specific configuration

## Resources

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)
- [Flutter documentation](https://docs.flutter.dev/) — tutorials, samples, guidance on mobile development, and a full API reference
