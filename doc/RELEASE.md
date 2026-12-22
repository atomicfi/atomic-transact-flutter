# Release Guide

This document describes how to create releases for the Atomic Transact Flutter plugin.

## Release Process

1. **Prepare the release**

   - Ensure all changes are committed and merged to master
   - Run tests to verify everything works
   - Update documentation if needed

2. **Update SDK dependencies (if needed)**

   - For iOS, run the **Update iOS SDK** workflow with the published Transact version or run
     `uv run scripts/update-ios-sdk.py <version>` locally. Review the three static ZIP URLs
     and checksums in `ios/atomic_transact_flutter/Package.swift`.
   - For Android, review the Dependabot update to `financial.atomic:transact`.
   - Run `dart pub publish --dry-run` and confirm the archive includes the plugin's
     Swift manifest and source and excludes all XCFrameworks.

3. **Create a GitHub Release**

   - Go to the Releases page on GitHub
   - Click "Create a new release"
   - Create a new tag following the format `vX.Y.Z` (e.g., `v3.13.4`)
   - Add release notes describing the changes
   - Click "Publish release"

4. **Automated Publishing**
   - The publish workflow will automatically trigger
   - It will update the version in `pubspec.yaml` and `lib/src/version.dart` to match the release tag
   - The package will be automatically published to pub.dev
