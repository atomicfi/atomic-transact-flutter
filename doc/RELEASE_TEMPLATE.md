# atomic_transact_flutter [VERSION] **CUT AND PASTE ME IN THE TITLE OF THE RELEASE**

## [RELEASE_DATE] (YYYY-MM-DD)

### Changes

- [CHANGE_DESCRIPTION_1]
- [CHANGE_DESCRIPTION_2]
- [CHANGE_DESCRIPTION_3]

### Platform SDK Versions

- Android [[ANDROID_SDK_VERSION]](https://github.com/atomicfi/atomic-transact-android/releases/tag/v[ANDROID_SDK_VERSION])
- iOS [[IOS_SDK_VERSION]](https://github.com/atomicfi/atomic-transact-ios/releases/tag/[IOS_SDK_VERSION])

**Full Changelog**: https://github.com/atomicfi/atomic-transact-flutter/compare[PREVIOUS_VERSION]...[VERSION]

---

## Template Usage Instructions

When creating a new release, replace the following placeholders:

- `[VERSION]` - The new version number (e.g., 3.12.2)
- `[RELEASE_DATE]` - Release date in YYYY-MM-DD format
- `[CHANGE_DESCRIPTION_X]` - Description of changes, features, or fixes
- `[ANDROID_SDK_VERSION]` - Version of the Android SDK (check android/build.gradle)
- `[IOS_SDK_VERSION]` - Version of the iOS SDK (check ios/atomic_transact_flutter/Package.swift)
- `[PREVIOUS_VERSION]` - Previous version for changelog comparison

### Finding Platform SDK Versions

- **Android SDK Version**: Check `transact_version` in `android/build.gradle`
- **iOS SDK Version**: Check the release version in the three binary target URLs in `ios/atomic_transact_flutter/Package.swift`
