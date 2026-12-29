import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/share/store/shares.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/sharing.dart";
import "fake/signed_in.dart";
import "fake/steps.dart";

void main() {
  group("a reader who has given an entry up", () {
    Future<Sharing> started() async {
      final given = await Sharing.start(
        content: "Mail".named("Key", "one"),
        seed: 53,
      );
      addTearDown(given.harness.stop);
      return given;
    }

    Future<VaultEntry> accepted(Sharing given) async {
      final Sharing(:ann, :bob, :entryId) = given;
      inviteAsked(ann.device.scope, (entryId: entryId, email: bob.email));
      await bob.device.untilInvited((waiting) => waiting.length == 1);
      invitationAccepted(bob.device.scope, entryId);
      final held = await bob.device.untilListed((listed) => listed.length == 1);
      return held.single;
    }

    test("cannot open what was saved after the revocation", () async {
      final given = await started();
      final Sharing(:harness, :ann, :bob, :entryId) = given;
      final kept = await accepted(given);
      expect(await harness.keptKeyOpens(kept, ann.email), isTrue);
      revokeAsked(ann.device.scope, (entryId: entryId, email: bob.email));
      await bob.device.untilListed((listed) => listed.isEmpty);
      expect(await harness.keptKeyOpens(kept, ann.email), isFalse);
    });

    test("cannot open what was saved after they dropped it", () async {
      final given = await started();
      final Sharing(:harness, :ann, :bob, :entryId) = given;
      final kept = await accepted(given);
      shareDropped(bob.device.scope, entryId);
      await bob.device.untilListed((listed) => listed.isEmpty);
      await ann.device.untilListed(
        (listed) => listed.single.version > kept.version,
      );
      expect(await harness.keptKeyOpens(kept, ann.email), isFalse);
    });

    test("cannot open what was saved after they declined", () async {
      final Sharing(:harness, :ann, :bob, :entryId) = await started();
      inviteAsked(ann.device.scope, (entryId: entryId, email: bob.email));
      await bob.device.untilInvited((held) => held.length == 1);
      final before = ann.device.entriesHeld.single;
      final carried = await Harness.cipher.openEntryKey(
        bob.device.signedIn.material.seed,
        Bytes.of(
          harness.world.sharedOf((
            ann.email,
            entryId,
          ))[bob.email]!.sealedEntryKey,
        ),
        entryId,
        formerly: false,
      );
      expect(carried, isNotNull);
      expect(
        await harness.keyOpens(
          entryKey: carried!,
          ownerEmail: ann.email,
          ownerAccountId: before.ownerAccountId,
          entryId: entryId,
        ),
        isTrue,
      );

      shareDropped(bob.device.scope, entryId);
      await bob.device.untilInvited((held) => held.isEmpty);
      await ann.device.untilListed(
        (listed) => listed.single.version > before.version,
      );
      expect(
        await harness.keyOpens(
          entryKey: carried,
          ownerEmail: ann.email,
          ownerAccountId: before.ownerAccountId,
          entryId: entryId,
        ),
        isFalse,
      );
    });
  });
}
