# Atomic Transact for Flutter

[![pub](https://img.shields.io/pub/v/atomic_transact_flutter.svg)](https://pub.dev/packages/atomic_transact_flutter)

A Flutter plugin that wraps the native [Atomic Transact SDKs](https://docs.atomicfi.com/reference/transact-sdk)

## Installation

This plugin requires **Flutter 3.44.0 or later** on both iOS and Android.

```sh
flutter pub add atomic_transact_flutter
```

### iOS requirements and migration

Use iOS 15 or later and Swift Package Manager (SwiftPM). Xcode downloads the
three static Transact frameworks from the pinned GitHub release and verifies
their checksums. You don't need to add a separate Transact package.

Flutter 3.44 enables SwiftPM by default. If you previously disabled it, remove
`enable-swift-package-manager: false` from your app's `pubspec.yaml` and run
`flutter config --enable-swift-package-manager`. After upgrading Flutter, run
`flutter pub get` and `flutter run` on iOS to migrate your Xcode project.

This plugin no longer ships a CocoaPods podspec. Other plugins can still use
CocoaPods. Keep any custom Podfile dependencies and hooks your app needs.
Review [Flutter's migration guide](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers)
and test each custom target before removing CocoaPods integration.

If you can't upgrade Flutter or enable SwiftPM yet, keep the preceding plugin
release. Copy the exact `atomic_transact_flutter` version from your last working
`pubspec.lock` into `pubspec.yaml` without a `^` prefix, then run `flutter pub get`.

### Android requirements

Flutter 3.44 requires Android API 24 or later. In `android/app/build.gradle.kts`,
use `minSdk = flutter.minSdkVersion` in `defaultConfig` or keep your app’s higher minimum.
For Groovy, use `minSdkVersion flutter.minSdkVersion` in `android/app/build.gradle`.

## Presentation style

Each platform has its own presentation style, and each one ignores the other's.
iOS presents Transact as a form sheet by default, and Android presents it full
screen. Pass `presentationStyleIOS` or `presentationStyleAndroid` to change
that:

```dart
await Atomic.transact(
  config: config,
  presentationStyleIOS: AtomicPresentationStyleIOS.fullScreen,
  presentationStyleAndroid: AtomicPresentationStyleAndroid.formSheet,
);
```

On Android, the form sheet is a bottom sheet over your dimmed app on phones,
and a centered card on screens of at least 600×480dp. It's modal, so users
close it with Transact's close button or the back button, not by swiping it
down or tapping outside it.

## Responding to data requests

Transact emits a data request when it needs information that only your app can
supply, such as card or identity details for a deferred payment method. Return
an `AtomicTransactDataResponse` from `onDataRequest` and it is sent back to
Transact. The handler may be asynchronous, so you can prompt the user or call
your backend before responding.

```dart
await Atomic.transact(
  config: config,
  onDataRequest: (request) async {
    // request.fields lists what Transact is asking for, e.g. ['card']
    final card = await promptForCard();

    return AtomicTransactDataResponse(
      card: AtomicTransactCardData(
        number: card.number,
        expiry: card.expiry, // MM/YY
        cvv: card.cvv,
        cardType: AtomicTransactCardType.debit,
      ),
      identity: const AtomicTransactIdentity(
        firstName: 'Ada',
        lastName: 'Lovelace',
        postalCode: '84043',
      ),
    );
  },
);
```

Returning `null` sends nothing back, and Transact keeps waiting for data.

## Running more than one Transact flow

Every `Atomic.transact` call gets its own callbacks, so launching Transact again
never replaces the callbacks of a flow that's still running. A task can keep
sending `onTaskStatusUpdate` after `onCompletion`, while its work finishes in
the background. `onCleanup` is the last callback a flow sends. After it, the
flow sends nothing more.

```dart
final task = await Atomic.transact(
  config: config,
  onTaskStatusUpdate: (update) => print('${update.taskId}: ${update.status}'),
  onCompletion: (type, response, error) => print('UI closed: ${type.name}'),
  onCleanup: () => print('done'),
);

// Stop receiving this flow's callbacks without closing Transact.
task.remove();
```

`Atomic.close()` closes every flow that hasn't finished or closed yet,
including hidden and paused ones. Those flows get `onCleanup` but not
`onCompletion`, so reset any "Transact is open" state there too.
`Atomic.hide()` hides every Transact on screen, and those flows keep running.

### Upgrading

- `Atomic.transact` no longer ignores calls while Transact is open. Every call
  launches Transact, so disable your launch button until `onCompletion` if you
  only want one flow at a time.
- `Atomic.transact` now returns a `Future<AtomicTransactTask>` instead of
  `Future<void>`. It throws a `PlatformException` if Transact can't be
  presented, so await it or catch the error.

*More info at [https://docs.atomicfi.com](https://docs.atomicfi.com).*

## Contributing

Atomic's SDK team maintains this SDK and makes all changes to its code. To report a bug, ask a question or request a feature, open a [GitHub issue](https://github.com/atomicfi/atomic-transact-flutter/issues/new); for a bug, also tell your Atomic account manager. See [CONTRIBUTING.md](CONTRIBUTING.md) for what to include, and [AGENTS.md](AGENTS.md) if you use an AI coding agent.
