import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/session/model/session.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/held.dart";
import "fake/holder_steps.dart";
import "fake/signed_in.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

void main() {
  String heldFor(Harness harness, String email) =>
      harness.world.accounts[email]!.id;

  Future<void> entryHeldFor(
    Harness harness, {
    required String email,
    required KeyMaterial material,
    required String entryId,
    required EntryContent content,
  }) async {
    final entryKey = EntryKey(Harness.cipher.mintKey());
    harness.world.entries[(email, entryId)] = FakeEntry(
      sealedEntryKey: (await Harness.cipher.keepEntryKey(
        material,
        entryKey,
        entryId,
      )).value,
      sealedContent: (await Harness.cipher.sealEntry(
        entryKey.key,
        content,
        boundTo: Harness.cipher.entrySealBinding(
          accountId: heldFor(harness, email),
          entryId: entryId,
          version: VaultEntry.versionSealedBefore,
          formerly: false,
        ),
      )).value,
      listedAt: harness.world.now,
      updatedAt: harness.world.now,
      version: VaultEntry.versionSealedBefore,
    );
  }

  Future<void> sealedToDevice(
    Harness harness,
    SessionSignedIn held,
    KeyMaterial material,
  ) async {
    final account = harness.world.accounts[held.account.email.text]!;
    account.devices[held.account.deviceId] = account
        .devices[held.account.deviceId]!
        .changed(
          sealedKeyMaterial: (await Harness.cipher.sealTo(
            held.device.sealingKey!,
            material.encoded,
            const Purpose.keyMaterial(),
          )).value,
        );
  }

  group("the account's key material as it reaches a device signed in", () {
    test("is taken where the account's own identity vouches for it", () async {
      final harness = await HarnessFlows.started();
      final device = harness.device();
      final phrase = await device.scope.signUpWith("ann@example.org");
      final held = device.signedIn;

      final secrets = await Harness.cipher.accountSecretsOf(phrase);
      final minted = await secrets.materialAt(count: held.material.count + 1);
      await sealedToDevice(harness, held, minted);
      await entryHeldFor(
        harness,
        email: "ann@example.org",
        material: minted,
        entryId: "the-bank",
        content: "The bank".named("Username", "ann"),
      );

      entriesReread(device.scope);
      final listed = await device.untilListed((rows) => rows.length == 1);
      expect(listed.single.content.name, "The bank");
      expect(device.signedIn.material, minted);
    });

    test("is left alone where the server minted it of itself", () async {
      final harness = await HarnessFlows.started();
      final device = harness.device();
      await device.scope.signUpWith("ann@example.org");
      await device.saved("Mail".named("Key", "one"), 55);
      final held = device.signedIn;

      await sealedToDevice(
        harness,
        held,
        await held.material.recovery.mintedByTheServer(
          count: held.material.count + 9,
        ),
      );
      await entryHeldFor(
        harness,
        email: "ann@example.org",
        material: held.material,
        entryId: "the-bank",
        content: "The bank".named("Username", "ann"),
      );

      entriesReread(device.scope);
      final listed = await device.untilListed((rows) => rows.length == 2);
      expect(
        listed.map((entry) => entry.content.name),
        containsAll(const ["Mail", "The bank"]),
      );
      expect(device.signedIn.material, held.material);
    });

    test(
      "is left alone where it names an identity of the server's own",
      () async {
        final harness = await HarnessFlows.started();
        final device = harness.device();
        await device.scope.signUpWith("ann@example.org");
        await device.saved("Mail".named("Key", "one"), 56);
        final held = device.signedIn;

        await sealedToDevice(
          harness,
          held,
          await MaterialSteps.underAnotherIdentity(
            count: held.material.count + 9,
          ),
        );
        await entryHeldFor(
          harness,
          email: "ann@example.org",
          material: held.material,
          entryId: "the-bank",
          content: "The bank".named("Username", "ann"),
        );

        entriesReread(device.scope);
        final listed = await device.untilListed((rows) => rows.length == 2);
        expect(
          listed.map((entry) => entry.content.name),
          containsAll(const ["Mail", "The bank"]),
        );
        expect(device.signedIn.material, held.material);
      },
    );
  });
}
