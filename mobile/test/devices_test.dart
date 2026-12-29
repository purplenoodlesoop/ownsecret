import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/devices/model/devices.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/devices/store/leaving.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

void main() {
  group("the account's devices", () {
    test("are listed, with the one in hand marked", () async {
      final harness = await Harness.start();
      final (first, _, _) = await harness.twoDevices();
      final listed = await first.scope.until<Devices, DevicesListed>(
        devices,
        where: (held) => held.devices.length == 2,
      );
      final held = await first.scope.until<Session, SessionSignedIn>(session);
      expect(listed.currentDeviceId, held.account.deviceId);
      expect(
        listed.devices.map((device) => device.name),
        containsAll(["First device", "Second device"]),
      );
      expect(listed.devices.where(listed.isThisDevice).length, 1);
      await harness.stop();
    });

    test("wipe themselves once cut off", () async {
      final harness = await Harness.start();
      final (first, second, phrase) = await harness.twoDevices();
      first.scope.cutOffWith(await first.theOther(), phrase.text);
      await second.scope.until<Session, SessionSignedOut>(session);
      expect(first.scope.read(session), isA<SessionSignedIn>());
      await harness.stop();
    });
  });

  group("leaving", () {
    test("signing out wipes the device it is done from", () async {
      final harness = await Harness.start();
      final (first, second, _) = await harness.twoDevices();
      signedOut(second.scope);
      await second.scope.until<Session, SessionSignedOut>(session);
      expect(first.scope.read(session), isA<SessionSignedIn>());
      await harness.stop();
    });

    test("deleting the account wipes every device and frees it", () async {
      final harness = await Harness.start();
      final (first, second, _) = await harness.twoDevices();
      accountDeleted(first.scope);
      await first.scope.until<Session, SessionSignedOut>(session);
      await second.scope.until<Session, SessionSignedOut>(session);
      expect(harness.world.accounts, isEmpty);
      final third = harness.device(name: "Third device", seed: 3).scope;
      await third.signUpWith("ann@example.org");
      expect(harness.world.accounts.keys, ["ann@example.org"]);
      await harness.stop();
    });

    test("is unavailable with the reason while the server is gone", () async {
      final harness = await Harness.start();
      final first = harness.device(name: "First device").scope;
      await first.signUpWith("ann@example.org");
      await first.until<Reach, ReachReachable>(reach);
      expect(first.read(accountChanges), const AccountChanges.allowed());
      await harness.stop();
      final blocked = await first.until<AccountChanges, ChangesBlocked>(
        accountChanges,
      );
      expect(blocked.reason, isNotEmpty);
    });
  });
}
