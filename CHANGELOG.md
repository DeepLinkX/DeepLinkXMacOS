## 0.3.2

### Added

* Resolve a bundle ID through NSWorkspace and open the application or a mailto URI with that exact application.

## 0.3.1

### Fixed

* Report failures from the bundle lookup channel separately from an unavailable application.

## 0.3.0

### Breaking Changes

* Require Flutter 3.50.0 and Dart 3.14.0. Set the macOS deployment target to 12.0 for Swift Package Manager and CocoaPods.

### Changed

* Declare FlutterFramework as a Swift package dependency for Flutter 3.50 hosts.
* Use platform interface 0.1.1 and url_launcher 6.3.3 or later in the same major release.

## 0.2.0

Added Swift Package Manager support for the macOS federated plugin via
`macos/deeplink_x_macos/Package.swift` while keeping CocoaPods compatibility.

## 0.1.0

Updated deeplink_x_platform_interface to 0.1.0
New reliable approach to handle launcher util is app installed

## 0.0.3

Added missing registerWith method

## 0.0.2

Fix supported platforms

## 0.0.1

First release.
