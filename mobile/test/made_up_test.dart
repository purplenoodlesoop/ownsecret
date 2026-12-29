import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/writes.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/held_vault.dart";
import "fake/holder_steps.dart";
import "fake/sharing.dart";
import "fake/steps.dart";

void main() {
  const keys = Harness.cipher;
  final changed = "Mail".named("Password", "changed");

  Future<Sharing> started() async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    return given;
  }

  Future<void> saves(Sharing given) async {
    given.harness.world.tellShares((given.ann.email, given.entryId));
    entrySaved(given.hers.scope, (entryId: given.entryId, content: changed));
    await given.hers.untilListed(
      (held) => held.any((one) => one.content == changed),
    );
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }

  group("what a server makes up", () {
    test("as somebody an entry is shared with gets no key", () async {
      final given = await started();
      final Sharing(:harness, :ann, :entryId) = given;
      final eve = await harness.holderOn("eve@example.org", seed: 6);
      harness.world.shares[(ann.email, entryId)] = {
        eve.email: FakeShare(
          sealedEntryKey: const <int>[],
          sealedName: const <int>[],
          sharedAt: harness.world.now,
          accepted: true,
        ),
      };
      await saves(given);
      expect(
        harness.world.sharedOf((ann.email, entryId))[eve.email]!.sealedEntryKey,
        isEmpty,
      );
      expect(eve.device.entriesHeld, isEmpty);
    });

    test("as a link gets no key", () async {
      final given = await started();
      final Sharing(:harness, :ann, :entryId) = given;
      harness.world.links["planted"] = FakeLink(
        owned: (ann.email, entryId),
        sealedEntryKey: const <int>[],
        sealedSecret: (await keys.sealTo(
          Bytes.of(harness.world.byEmail(ann.email)!.accountKey),
          keys.mintKey(),
          const Purpose.linkSecret("planted"),
        )).value,
        madeAt: harness.world.now,
      );
      await saves(given);
      expect(harness.world.links["planted"]!.sealedEntryKey, isEmpty);
    });

    test("as an entry of one's own does not open", () async {
      final Sharing(:harness, :ann, :hers) = await started();
      final entryKey = EntryKey(keys.mintKey());
      harness.world.entries[(ann.email, "planted")] = FakeEntry(
        sealedEntryKey: (await keys.sealEntryKey(
          Bytes.of(harness.world.byEmail(ann.email)!.accountKey),
          entryKey,
          "planted",
        )).value,
        sealedContent: (await keys.sealEntry(
          entryKey.key,
          changed,
          boundTo: keys.entrySealBinding(
            accountId: harness.world.byEmail(ann.email)!.id,
            entryId: "planted",
            version: 1,
            formerly: false,
          ),
        )).value,
        listedAt: harness.world.now,
        updatedAt: harness.world.now,
        version: 1,
      );
      entriesReread(hers.scope);
      await Harness.waitUntil(
        () => hers.scope.read(entries).shut.length == 1,
        "the planted entry was never listed as shut",
      );
      expect(hers.entriesHeld.map((one) => one.entryId), [isNot("planted")]);
    });
  });
}
