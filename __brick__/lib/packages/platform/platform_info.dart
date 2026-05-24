import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

enum DeviceType { ios, android }

/// Immutable snapshot of platform and build metadata, resolved once at startup.
///
/// {@category Core-Api}
final class PlatformInfo {
  const PlatformInfo._({
    required this.appVersion,
    required this.appBuildNumber,
    required this.packageName,
    required this.deviceModel,
    required this.deviceOSVersion,
    required this.deviceType,
    required this.isEmulator,
  });

  static Future<PlatformInfo> init({
    required String appVersion,
    required String appBuildNumber,
    required String packageName,
  }) async {
    final DeviceInfoPlugin plugin = DeviceInfoPlugin();
    if (Platform.isIOS) {
      final IosDeviceInfo info = await plugin.iosInfo;
      return PlatformInfo._(
        appVersion: appVersion,
        appBuildNumber: appBuildNumber,
        packageName: packageName,
        deviceModel: info.utsname.machine,
        deviceOSVersion: info.systemVersion,
        deviceType: DeviceType.ios,
        isEmulator: !info.isPhysicalDevice,
      );
    } else if (Platform.isAndroid) {
      final AndroidDeviceInfo info = await plugin.androidInfo;
      return PlatformInfo._(
        appVersion: appVersion,
        appBuildNumber: appBuildNumber,
        packageName: packageName,
        deviceModel: info.model,
        deviceOSVersion: info.version.release,
        deviceType: DeviceType.android,
        isEmulator: !info.isPhysicalDevice,
      );
    } else if (Platform.isLinux || Platform.isMacOS || Platform.isWindows || Platform.isFuchsia) {
      return PlatformInfo._(
        appVersion: appVersion,
        appBuildNumber: appBuildNumber,
        packageName: packageName,
        deviceModel: 'Desktop',
        deviceOSVersion: Platform.operatingSystemVersion,
        deviceType: DeviceType.android, // Treat desktop as Android for API purposes.
        isEmulator: false,
      );
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  final String appVersion;
  final String appBuildNumber;
  final String packageName;
  final String deviceModel;
  final String deviceOSVersion;
  final DeviceType deviceType;
  final bool isEmulator;
}
