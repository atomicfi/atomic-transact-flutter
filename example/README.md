# atomic_transact_flutter_example

Demonstrates the `atomic_transact_flutter` plugin with a multi-tab UI for testing Pay Link and User Link flows, viewing SDK events, and configuring settings.

## Prerequisites

- Flutter 3.44.0 or later on both platforms
- Xcode 16+ (for iOS builds, minimum iOS 15 deployment target)
- Android Studio / JDK 17 (for Android builds)

Check your setup with `flutter doctor`.

## Running the app

From the `example/` directory:

```sh
flutter pub get

# iOS simulator
flutter run -d iphone

# Android emulator
flutter run -d android

# List available devices
flutter devices
```

## Upgrading an existing iOS app

This example requires Swift Package Manager. Flutter 3.44 enables it by default.
If you disabled it, remove any `enable-swift-package-manager: false` override
in `pubspec.yaml` and run `flutter config --enable-swift-package-manager`.
Run `flutter pub get` and `flutter run` on iOS to migrate the project.

Follow [Flutter's migration guide](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers)
for custom Podfiles and targets. Keep CocoaPods for other plugins that still
need it. To defer migration, pin the exact plugin version from your last
working `pubspec.lock` in your app's `pubspec.yaml` without a caret.

## Building

```sh
# iOS (release build, no codesign)
flutter build ios --no-codesign

# Android debug APK
flutter build apk --debug

# Android release APK
flutter build apk --release
```
