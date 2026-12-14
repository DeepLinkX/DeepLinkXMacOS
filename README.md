# deeplink_x_macos

The MacOS implementation of `deeplink_x`.

## Swift Package Manager

This plugin now includes Swift Package Manager metadata in
`macos/deeplink_x_macos/Package.swift`.

To test SPM resolution in a Flutter app, enable Flutter's SPM integration:

```sh
flutter config --enable-swift-package-manager
```

The plugin continues to support CocoaPods for projects that have not migrated.

## Compatibility

Version 0.3.1 supports DeeplinkX 2.0 and requires Flutter 3.50.0 and Dart 3.14.0. Launch URLs through the system handler and check app availability by bundle identifier. The minimum deployment target is macOS 12.0.

## Usage

This package is **endorsed**, which means you can simply use `deeplink_x`
normally. This package will be automatically included in your app when you do,
so you do not need to add it to your `pubspec.yaml`.

However, if you `import` this package to use any of its APIs directly, you
should add it to your `pubspec.yaml` as usual.

Report failures from the bundle lookup channel separately from an unavailable application.
