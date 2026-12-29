import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/devices/model/cut_off.dart";
import "package:ownsecret/devices/model/devices.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/phrase/model/recognition.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

void main() {
  group("cutting a device off", () {
    test("asks for the twelve words once it is confirmed", () async {
      final harness = await HarnessFlows.started();
      final (first, _, _) = await harness.twoDevices();
      final going = await first.theOther();
      expect(first.scope.read(cutOff), const CutOff.none());
      cutOffAsked(first.scope, (deviceId: going, name: "Second device"));
      final asking = await first.scope.until<CutOff, CutOffAsking>(cutOff);
      expect(asking.deviceId, going);
      expect(asking.words, "");
      expect(harness.world.accounts["ann@example.org"]!.devices.length, 2);
    });

    test("lands with the account's own words, and the devices that "
        "remain take what it minted", () async {
      final harness = await HarnessFlows.started();
      final (first, second, phrase) = await harness.twoDevices();
      final third = harness.device(name: "Third device", seed: 3);
      await third.scope.joinAs(first.scope, "ann@example.org");
      await first.saved("Mail".named("Key", "one"), 61);
      await second.untilListed((listed) => listed.length == 1);
      final before = (second.scope.read(session) as SessionSignedIn).material;

      final listed = await first.scope.until<Devices, DevicesListed>(
        devices,
        where: (held) => held.devices.length == 3,
      );
      first.scope.cutOffWith(
        listed.devices.firstWhere((one) => one.name == "Third device").deviceId,
        phrase.text,
      );
      await Harness.waitUntil(
        () => harness.world.accounts["ann@example.org"]!.devices.length == 2,
        "the device was never cut off",
      );
      await first.scope.until<CutOff, CutOffNone>(cutOff);

      final minted = (first.scope.read(session) as SessionSignedIn).material;
      expect(minted.count, before.count + 1);
      expect(minted.recovery, before.recovery);
      expect(await Harness.cipher.vouchesFor(before.recovery, minted), isTrue);
      await Harness.waitUntil(
        () =>
            (second.scope.read(session) as SessionSignedIn).material == minted,
        "the device that remained never took what was minted",
      );
      await third.dispose();
    });

    test("cuts nothing off with any other words", () async {
      final harness = await HarnessFlows.started();
      final (first, second, _) = await harness.twoDevices();
      final entryId = await first.saved("Mail".named("Key", "one"), 62);
      await second.untilListed((listed) => listed.length == 1);
      final held = second.scope.read(session);
      final sealed = harness.world.entries[("ann@example.org", entryId)]!;
      final was = (
        version: sealed.version,
        content: [...sealed.sealedContent],
        entryKey: [...sealed.sealedEntryKey],
      );

      first.scope.cutOffWith(
        await first.theOther(),
        RecoveryPhrase.mint(Random(77)).text,
      );
      final said = await first.scope.until<CutOff, CutOffAsking>(
        cutOff,
        where: (asking) => asking.error != null,
      );
      expect(said.error, Answer.notTheAccounts.said);
      expect(harness.world.accounts["ann@example.org"]!.devices.length, 2);
      expect(second.scope.read(session), held);
      final now = harness.world.entries[("ann@example.org", entryId)]!;
      expect(now.version, was.version);
      expect(now.sealedContent, was.content);
      expect(now.sealedEntryKey, was.entryKey);
      expect(
        (first.scope.read(session) as SessionSignedIn).material,
        held.held,
      );
      await second.dispose();
    });

    test("asks for the words again the next time", () async {
      final harness = await HarnessFlows.started();
      final first = harness.device(name: "First device");
      final phrase = await first.scope.signUpWith("ann@example.org");
      final second = harness.device(name: "Second device", seed: 2);
      await second.scope.joinAs(first.scope, "ann@example.org");
      final third = harness.device(name: "Third device", seed: 3);
      await third.scope.joinAs(first.scope, "ann@example.org");
      final listed = await first.scope.until<Devices, DevicesListed>(
        devices,
        where: (held) => held.devices.length == 3,
      );
      final going = listed.devices
          .where((one) => !listed.isThisDevice(one))
          .toList();

      first.scope.cutOffWith(going.first.deviceId, phrase.text);
      await Harness.waitUntil(
        () => harness.world.accounts["ann@example.org"]!.devices.length == 2,
        "the first device was never cut off",
      );
      await first.scope.until<CutOff, CutOffNone>(cutOff);
      cutOffAsked(first.scope, (
        deviceId: going.last.deviceId,
        name: going.last.name,
      ));
      final asking = await first.scope.until<CutOff, CutOffAsking>(cutOff);
      expect(asking.words, "");
      cutOffWordsTyped(first.scope, phrase.text);
      cutOffSubmitted(first.scope);
      await Harness.waitUntil(
        () => harness.world.accounts["ann@example.org"]!.devices.length == 1,
        "the second device was never cut off",
      );
      await second.dispose();
      await third.dispose();
    });
  });
}
