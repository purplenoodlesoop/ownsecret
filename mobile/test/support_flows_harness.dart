import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/devices/model/devices.dart";
import "package:ownsecret/devices/store/devices.dart";

import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/steps.dart";

extension HarnessFlows on Harness {
  static Future<Harness> started() async {
    final harness = await Harness.start();
    addTearDown(harness.stop);
    return harness;
  }

  static Future<(Harness, Holder)> withAnn() async {
    final harness = await started();
    return (harness, await harness.holderOn("ann@example.org"));
  }
}

extension DeviceFlows on Device {
  Future<String> theOther() async {
    final listed = await scope.until<Devices, DevicesListed>(
      devices,
      where: (held) => held.devices.length == 2,
    );
    return listed.devices
        .firstWhere((one) => !listed.isThisDevice(one))
        .deviceId;
  }
}
