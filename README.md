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

Version 0.3.2 supports DeeplinkX 2.0 and requires Flutter 3.50.0 and Dart 3.14.0. Launch URLs through the system handler and check app availability by bundle identifier. The minimum deployment target is macOS 12.0.

## Usage

This package is **endorsed**, which means you can simply use `deeplink_x`
normally. This package will be automatically included in your app when you do,
so you do not need to add it to your `pubspec.yaml`.

However, if you `import` this package to use any of its APIs directly, you
should add it to your `pubspec.yaml` as usual.

Report failures from the bundle lookup channel separately from an unavailable application.

## Native desktop mail

Resolve a bundle ID through NSWorkspace and open the application or a mailto URI with that exact application. Use `com.microsoft.Outlook` or `ch.protonmail.desktop`. A bundle lookup does not prove that the client accepts a message.

Use `isAppInstalledByPackageName` for visibility, `launchAppByPackageName` for opening, and `launchNativeUrl(uri, packageName: id)` for a targeted draft. The last call accepts only a mailto URI and a known mail client. Missing clients return false. A malformed request cannot open the default mail handler or a browser.

Test with a different default mail app, the selected client closed and open, and then the client missing. Check recipients, CC, BCC, subject, Unicode, line breaks and cancellation using synthetic data. Never send the test message. An accepted handoff cannot confirm field rendering or delivery.

[Platform reference](https://developer.apple.com/documentation/appkit/nsworkspace) checked 22 December 2026.
