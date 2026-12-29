import "dart:io";

import "package:device_info_plus/device_info_plus.dart";
import "package:flutter/foundation.dart";
import "package:ownsecret/session/model/browser_agent.dart";

abstract interface class DeviceNames {
  Future<String> read();
}

final class PlatformDeviceNames implements DeviceNames {
  PlatformDeviceNames({DeviceInfoPlugin? info})
    : _info = info ?? DeviceInfoPlugin();

  final DeviceInfoPlugin _info;

  @override
  Future<String> read() async {
    if (kIsWeb) {
      return BrowserAgent.reading((await _info.webBrowserInfo).userAgent ?? "")
          .named;
    }
    if (Platform.isAndroid) {
      final android = await _info.androidInfo;
      return "${android.manufacturer} ${android.model}";
    }
    if (Platform.isIOS) {
      return (await _info.iosInfo).name;
    }
    if (Platform.isMacOS) {
      return (await _info.macOsInfo).computerName;
    }
    if (Platform.isLinux) {
      return (await _info.linuxInfo).prettyName;
    }
    return Platform.localHostname;
  }
}

final class FixedDeviceNames implements DeviceNames {
  const FixedDeviceNames(this.name);

  final String name;

  @override
  Future<String> read() async => name;
}
