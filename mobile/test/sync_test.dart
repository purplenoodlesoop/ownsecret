import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/devices/model/approvals.dart";
import "package:ownsecret/devices/model/devices.dart";
import "package:ownsecret/devices/store/approvals.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/store/sign_in.dart";
import "package:ownsecret/sync/model/sync.dart";
import "package:ownsecret/sync/store/watch.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/steps.dart";
import "fake/transport.dart";

extension on Harness {
  Future<void> goAway(Device device) async {
    world.hangUp();
    await device.scope.until<Reach, ReachUnreachable>(reach);
  }

  Future<void> awayAndBack(
    Device device, {
    Duration within = Harness.patience,
  }) async {
    await goAway(device);
    world.comeBack();
    await device.scope.until<Reach, ReachReachable>(reach, within: within);
  }
}

void main() {
  test("a signed-in device follows the account down one stream", () async {
    final harness = await Harness.start();
    final ann = await harness.holderOn("ann@example.org", name: "Hers");
    final laptop = harness.device(name: "A laptop", seed: 2);
    await laptop.scope.joinAs(ann.device.scope, ann.email);
    await ann.device.scope.until<Reach, ReachReachable>(reach);

    final held = harness.world.byEmail(ann.email)!;
    final hers = held.devices.values.firstWhere(
      (device) => device.name == "Hers",
    );
    expect(hers.watchers.length, 1);

    final asking = harness.device(name: "A third device", seed: 3);
    signInServerTyped(asking.scope, Harness.server.text);
    signInEmailTyped(asking.scope, ann.email);
    signInJoinAsked(asking.scope);
    await ann.device.scope.until<Approvals, Approvals>(
      approvals,
      where: (waiting) => waiting.waiting.isNotEmpty,
    );

    await laptop.saved("Mail".named(), 50);
    await ann.device.untilListed((listed) => listed.length == 1);

    expect(hers.watchers.length, 1);
    await harness.stop();
  });

  group("a device that has lost the server", () {
    test("is in full use again once it answers, untouched", () async {
      final harness = await Harness.start();
      final ann = await harness.holderOn("ann@example.org");
      final laptop = harness.device(name: "A laptop", seed: 2);
      await laptop.scope.joinAs(ann.device.scope, ann.email);
      await ann.device.scope.until<Reach, ReachReachable>(reach);

      await harness.goAway(ann.device);
      expect(ann.device.scope.read(accountChanges), isA<ChangesBlocked>());

      await laptop.saved("Mail".named(), 50);

      harness.world.comeBack();
      await ann.device.scope.until<Reach, ReachReachable>(reach);
      expect(
        ann.device.scope.read(accountChanges),
        const AccountChanges.allowed(),
      );
      final listed = await ann.device.untilListed((held) => held.length == 1);
      expect(listed.single.content.name, "Mail");
      await harness.stop();
    });

    test("goes on trying after a failure of a kind it never met", () async {
      final harness = await Harness.start();
      final raising = RaisingChannel(harness.channel);
      final phone = harness.device(over: raising);
      await phone.scope.signUpWith("ann@example.org");
      await phone.scope.until<Sync, SyncLive>(watching);

      final asked = harness.world.watchesAsked;
      raising.raising.add("Watch");
      harness.world.hangUp();
      harness.world.comeBack();
      await Harness.waitUntil(
        () => raising.raised == 1,
        "the stream never failed the way the test asked it to",
      );
      await Harness.waitUntil(
        () => harness.world.watchesAsked > asked,
        "the device never asked for a stream again",
      );
      await phone.scope.until<Sync, SyncLive>(watching);
      await phone.scope.until<Reach, ReachReachable>(reach);
      await harness.stop();
    });

    test("comes back no slower for having come back before", () async {
      final harness = await Harness.start();
      final ann = await harness.holderOn("ann@example.org");
      await ann.device.scope.until<Reach, ReachReachable>(reach);

      for (final _ in Iterable<int>.generate(4)) {
        await harness.awayAndBack(ann.device);
      }
      await harness.awayAndBack(ann.device, within: const Duration(seconds: 2));
      await harness.stop();
    });

    test("tries the server when the app is looked at again", () async {
      final harness = await Harness.start();
      final ann = await harness.holderOn("ann@example.org");
      await ann.device.scope.until<Reach, ReachReachable>(reach);
      await harness.goAway(ann.device);

      final asked = harness.world.watchesAsked;
      await Harness.waitUntil(
        () => harness.world.watchesAsked >= asked + 3,
        "the device stopped asking for a stream",
      );
      final waiting = harness.world.watchesAsked;
      ann.device.resumes.resume();
      await Harness.waitUntil(
        () => harness.world.watchesAsked > waiting,
        "coming back to the foreground waited out the wait instead",
        within: const Duration(milliseconds: 500),
      );
      await harness.stop();
    });

    test("asks for no stream at all once it has been rejected", () async {
      final harness = await Harness.start();
      final (first, second, phrase) = await harness.twoDevices();
      final listed = await first.scope.until<Devices, DevicesListed>(
        devices,
        where: (held) => held.devices.length == 2,
      );
      final other = listed.devices.firstWhere(
        (device) => !listed.isThisDevice(device),
      );

      first.scope.cutOffWith(other.deviceId, phrase.text);
      await second.scope.until<Session, SessionSignedOut>(session);
      final asked = harness.world.watchesAsked;
      await Future<void>.delayed(const Duration(milliseconds: 600));
      expect(harness.world.watchesAsked, asked);
      await harness.stop();
    });
  });
}
