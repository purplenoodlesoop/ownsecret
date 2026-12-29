import "dart:io";

import "package:device_info_plus/device_info_plus.dart";
import "package:ownsecret/unlock/model/platform_credential.dart";

abstract interface class StoreEnforcement {
  Future<bool> enforced();

  Future<bool> asksEveryRead();
}

enum DevicePlatform { android, ios, desktop }

abstract interface class DeviceRelease {
  Future<DevicePlatform> platform();

  Future<int?> level();
}

final class PlatformStoreEnforcement implements StoreEnforcement {
  const PlatformStoreEnforcement({
    required this.credential,
    required this.release,
  });

  final PlatformCredential credential;

  final DeviceRelease release;

  @override
  Future<bool> enforced() async => await _offered() && await _asks();

  @override
  Future<bool> asksEveryRead() async =>
      await release.platform() == DevicePlatform.ios && await enforced();

  Future<bool> _offered() async {
    try {
      return await credential.offered();
    } on Object catch (_) {
      return false;
    }
  }

  Future<bool> _asks() async => switch (await release.platform()) {
    DevicePlatform.ios => true,
    DevicePlatform.desktop => false,
    DevicePlatform.android => _holding(await release.level()),
  };

  static const androidHolding = 30;

  static bool _holding(int? sdk) => sdk != null && sdk >= androidHolding;
}

final class FixedStoreEnforcement implements StoreEnforcement {
  const FixedStoreEnforcement({required this.does, required this.everyRead});

  final bool does;

  final bool everyRead;

  @override
  Future<bool> enforced() async => does;

  @override
  Future<bool> asksEveryRead() async => does && everyRead;
}

final class PlatformDeviceRelease implements DeviceRelease {
  PlatformDeviceRelease({DeviceInfoPlugin? info})
    : _info = info ?? DeviceInfoPlugin();

  final DeviceInfoPlugin _info;

  @override
  Future<DevicePlatform> platform() async {
    if (Platform.isAndroid) {
      return DevicePlatform.android;
    }
    return Platform.isIOS ? DevicePlatform.ios : DevicePlatform.desktop;
  }

  @override
  Future<int?> level() async =>
      Platform.isAndroid ? (await _info.androidInfo).version.sdkInt : null;
}

final class FixedDeviceRelease implements DeviceRelease {
  const FixedDeviceRelease(this.on, {this.sdk});

  final DevicePlatform on;

  final int? sdk;

  @override
  Future<DevicePlatform> platform() async => on;

  @override
  Future<int?> level() async => sdk;
}
