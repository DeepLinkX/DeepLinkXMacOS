import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

/// Launches URLs using the macOS system handler.
class LauncherUtilMacOS extends LauncherUtilPlatform {
  /// Registers this class as the default instance of [LauncherUtilMacOS].
  static void registerWith() {
    LauncherUtilPlatform.instance = LauncherUtilMacOS();
  }

  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final MethodChannel methodChannel = const MethodChannel('deeplink_x_macos');

  @override
  Future<bool> launchUrl(Uri uri) async =>
      url_launcher.launchUrl(uri, mode: url_launcher.LaunchMode.externalApplication);

  @override
  Future<bool> launchAppByScheme(String scheme) async =>
      url_launcher.launchUrl(Uri.parse('$scheme://'), mode: url_launcher.LaunchMode.externalApplication);

  @override
  Future<bool> isAppInstalledByScheme(String scheme) async {
    throw UnimplementedError('isAppInstalledByScheme() not implemented on this platform.');
  }

  @override
  Future<bool> isAppInstalledByPackageName(String packageName) async =>
      await methodChannel.invokeMethod<bool>(
        'isBundleIDAvailable',
        {'bundleID': packageName},
      ) ??
      false;

  @override
  Future<bool> launchAppByPackageName(String packageName) async =>
      await methodChannel.invokeMethod<bool>('openApplication', {'id': packageName}) ?? false;

  @override
  Future<bool> launchNativeUrl(Uri uri, {String? packageName}) async {
    if (packageName == null || !uri.isScheme('mailto') || uri.hasAuthority || uri.hasFragment) {
      return false;
    }
    return await methodChannel.invokeMethod<bool>('openMail', {'id': packageName, 'uri': uri.toString()}) ?? false;
  }

  @override
  Future<void> launchIntent(AndroidIntentOption options) async {
    throw UnimplementedError('launchIntent() not implemented on this platform.');
  }
}
