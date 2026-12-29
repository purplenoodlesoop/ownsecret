import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/devices/model/devices.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/store/recovery.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/signed_in.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

void main() {
  group("cutting a device off", () {
    test("leaves it unable to read what is written afterwards", () async {
      final harness = await HarnessFlows.started();
      final (first, second, phrase) = await harness.twoDevices();
      final entryId = await first.saved("Mail".named("Key", "one"), 51);
      await second.untilListed((listed) => listed.length == 1);
      final theirs = (second.scope.read(session) as SessionSignedIn).material;
      expect(
        await harness.materialOpens(theirs, "ann@example.org", entryId),
        isTrue,
      );

      final listed = await first.scope.until<Devices, DevicesListed>(devices);
      final cut = listed.devices
          .where((device) => device.deviceId != listed.currentDeviceId)
          .single;
      first.scope.cutOffWith(cut.deviceId, phrase.text);
      await Harness.waitUntil(
        () => harness.world.accounts["ann@example.org"]!.devices.length == 1,
        "the device was never cut off",
      );

      expect(
        await harness.materialOpens(theirs, "ann@example.org", entryId),
        isFalse,
      );
      final held = await first.untilListed(
        (listed) =>
            listed.single.content.fields.whereType<EntryText>().single.value ==
            "one",
      );
      expect(held.single.content.name, "Mail");
      await second.dispose();
    });

    test("leaves the recovery phrase opening the account still", () async {
      final harness = await HarnessFlows.started();
      final first = harness.device(name: "First device");
      final phrase = await first.scope.signUpWith("ann@example.org");
      final second = harness.device(name: "Second device", seed: 2);
      await second.scope.joinAs(first.scope, "ann@example.org");
      await first.saved("Mail".named("Key", "one"), 52);
      await second.untilListed((listed) => listed.length == 1);

      final listed = await first.scope.until<Devices, DevicesListed>(devices);
      first.scope.cutOffWith(
        listed.devices
            .where((device) => device.deviceId != listed.currentDeviceId)
            .single
            .deviceId,
        phrase.text,
      );
      await Harness.waitUntil(
        () => harness.world.accounts["ann@example.org"]!.devices.length == 1,
        "the device was never cut off",
      );
      await second.dispose();

      final third = harness.device(name: "Third device", seed: 3);
      recoveryServerTyped(third.scope, Harness.server.text);
      recoveryWordsTyped(third.scope, phrase.text);
      recoverySubmitted(third.scope);
      await third.scope.until<Session, SessionSignedIn>(session);
      final back = await third.untilListed((listed) => listed.length == 1);
      expect(back.single.content, "Mail".named("Key", "one"));
      await third.dispose();
    });

    test("leaves the key it minted where the old one is handed back", () async {
      final harness = await HarnessFlows.started();
      final (first, second, phrase) = await harness.twoDevices();
      final entryId = await first.saved("Mail".named("Key", "one"), 54);
      await second.untilListed((listed) => listed.length == 1);

      final account = harness.world.accounts["ann@example.org"]!;
      final staying = account.devices[second.signedIn.account.deviceId]!;
      final handedBack = [...staying.sealedKeyMaterial];
      expect(handedBack, isNotEmpty);

      final listed = await second.scope.until<Devices, DevicesListed>(devices);
      second.scope.cutOffWith(
        listed.devices
            .where((device) => device.deviceId != listed.currentDeviceId)
            .single
            .deviceId,
        phrase.text,
      );
      await Harness.waitUntil(
        () => harness.world.accounts["ann@example.org"]!.devices.length == 1,
        "the device was never cut off",
      );
      final minted = second.signedIn.material;
      expect(minted.count, KeyMaterial.firstCount + 1);

      account.devices[staying.id] = staying.changed(
        sealedKeyMaterial: handedBack,
      );
      entriesReread(second.scope);
      await second.untilListed(
        (held) =>
            held.single.content.fields.whereType<EntryText>().single.value ==
            "one",
      );
      expect(second.signedIn.material, minted);
      expect(
        await harness.materialOpens(minted, "ann@example.org", entryId),
        isTrue,
      );
      await first.dispose();
    });

    test("is offered for every device but the one in hand", () async {
      final harness = await HarnessFlows.started();
      final (first, second, _) = await harness.twoDevices();
      final listed = await first.scope.until<Devices, DevicesListed>(devices);
      expect(listed.devices.length, 2);
      expect(listed.devices.where(listed.isThisDevice).length, 1);
      await second.dispose();
    });
  });
}
