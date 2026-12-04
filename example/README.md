# wisetrack_example

Demonstrates how to use the wisetrack plugin.

## Running the iOS example

Use Flutter 3.44 or later with Swift Package Manager enabled, a Swift 6
toolchain, and an iOS 15.0 or later device or simulator. Build from a checkout
whose root directory is named `wisetrack`. The example uses a local path
dependency, so a different directory name can trigger a
[SwiftPM package identity error](https://github.com/flutter/flutter/issues/186881).

Flutter resolves `WiseTrackLib` through SwiftPM and uses CocoaPods for the
stable `flutter_inappwebview_ios` dependency and its dependencies. Check
`ios/Runner.xcworkspace/xcshareddata/swiftpm/Package.resolved` for `ios-sdk-spm`
and `ios/Podfile.lock` for the WebView pods.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
