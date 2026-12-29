import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";
import "package:ownsecret/signin/store/recovery.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/sharing.dart";
import "fake/steps.dart";

void main() {
  Future<Sharing> started() async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    return given;
  }

  group("the owner's list for an entry", () {
    test("holds who has accepted and who is still waiting", () async {
      final Sharing(:bob, :hers, :his, :entryId, :invited, :sharesOn) =
          await started();
      await invited();
      final shares = sharesOn(hers);
      expect(shares.read(recipients), isA<RecipientsAsking>());
      final waiting = await shares.until<Recipients, RecipientsKnown>(
        recipients,
        where: (held) => held.held.length == 1,
      );
      expect(waiting.held.single.accepted, isFalse);
      invitationAccepted(his.scope, entryId);
      final taken = await shares.until<Recipients, RecipientsKnown>(
        recipients,
        where: (held) => held.held.single.accepted,
      );
      expect(taken.held.single.email, bob.email);
    });

    test("revokes, and his copy goes without his touching it", () async {
      final Sharing(:bob, :hers, :his, :entryId, :accepted) = await started();
      await accepted();
      revokeAsked(hers.scope, (entryId: entryId, email: bob.email));
      await his.untilListed((listed) => listed.isEmpty);
      expect(hers.entriesHeld.length, 1);
    });

    test("revokes from a device the phrase let in", () async {
      final Sharing(:harness, :ann, :bob, :his, :entryId, :accepted) =
          await started();
      await accepted();
      final back = harness.device(name: "Hers again", seed: 3);
      recoveryServerTyped(back.scope, Harness.server.text);
      recoveryWordsTyped(back.scope, ann.phrase.text);
      recoverySubmitted(back.scope);
      await back.untilListed((listed) => listed.length == 1);
      revokeAsked(back.scope, (entryId: entryId, email: bob.email));
      await his.untilListed((listed) => listed.isEmpty);
      final held = await back.untilListed(
        (listed) => listed.single.version > 1,
      );
      expect(held.single.content, "Mail".named("Username", "ann"));
    });

    test("withdraws, and the invitation leaves the same way", () async {
      final Sharing(:bob, :hers, :his, :entryId, :invited) = await started();
      await invited();
      revokeAsked(hers.scope, (entryId: entryId, email: bob.email));
      await his.untilInvited((waiting) => waiting.isEmpty);
      expect(his.entriesHeld, isEmpty);
      expect(hers.entriesHeld.length, 1);
    });
  });

  group("an entry the owner deletes", () {
    test("leaves the list it was shared onto", () async {
      final Sharing(:hers, :his, :entryId, :accepted) = await started();
      await accepted();
      entryDeleted(hers.scope, entryId);
      await his.untilListed((listed) => listed.isEmpty);
      await hers.untilListed((listed) => listed.isEmpty);
    });
  });

  group("an invite", () {
    test("is refused for an address no account is registered under", () async {
      final Sharing(:hers, :his, :entryId) = await started();
      inviteAsked(hers.scope, (entryId: entryId, email: "nobody@example.org"));
      final said = await hers.scope.until<Invite, InviteFailed>(invite);
      expect(
        said,
        const Invite.failed("No account is registered under that address."),
      );
      expect(his.entriesHeld, isEmpty);
    });

    test("is refused where an invitation is already waiting", () async {
      final Sharing(:bob, :hers, :entryId, :invited) = await started();
      await invited();
      inviteAsked(hers.scope, (entryId: entryId, email: bob.email));
      final said = await hers.scope.until<Invite, InviteFailed>(invite);
      expect(
        said,
        const Invite.failed(
          "That entry is already shared with them, or an invitation is "
          "already waiting.",
        ),
      );
    });

    test("is refused for an address it is already shared with", () async {
      final Sharing(:bob, :hers, :entryId, :accepted) = await started();
      await accepted();
      inviteAsked(hers.scope, (entryId: entryId, email: bob.email));
      await hers.scope.until<Invite, InviteFailed>(invite);
    });

    test(
      "is refused when the server names a key nothing can be sealed to",
      () async {
        final Sharing(:harness, :ann, :bob, :hers, :his, :entryId) =
            await started();
        final own = Bytes.of(harness.world.accounts[bob.email]!.accountKey);
        final nothing = Bytes.of([
          ...List.filled(KeyLength.former, 0),
          ...own.lattice.value,
        ]);
        harness.world
          ..rekey(harness.world.accounts[bob.email]!, accountKey: nothing.value)
          ..proofs[bob.email] = (await Harness.cipher.accountKeyProofOf(
            bob.secrets,
            nothing,
          )).value;
        inviteAsked(hers.scope, (entryId: entryId, email: bob.email));
        final said = await hers.scope.until<Invite, InviteFailed>(invite);
        expect(said, const Invite.failed(UnsealableKey.reason));
        expect(harness.world.sharedOf((ann.email, entryId)), isEmpty);
        expect(his.invitations, isEmpty);
      },
    );

    test("is refused for the owner's own address", () async {
      final Sharing(:hers, :entryId) = await started();
      inviteAsked(hers.scope, (entryId: entryId, email: "ANN@example.org"));
      final said = await hers.scope.until<Invite, InviteFailed>(invite);
      expect(said, const Invite.failed("That is this account's own address."));
    });

    test("is refused for text that is not an address at all", () async {
      final Sharing(:hers, :entryId) = await started();
      inviteAsked(hers.scope, (entryId: entryId, email: "not an address"));
      final said = await hers.scope.until<Invite, InviteFailed>(invite);
      expect(said, const Invite.failed("That is not an email address."));
    });

    test(
      "reaches the account whose address was typed in another case",
      () async {
        final Sharing(:hers, :his, :entryId) = await started();
        inviteAsked(hers.scope, (entryId: entryId, email: "BOB@Example.org"));
        final waiting = await his.untilInvited((held) => held.length == 1);
        expect(waiting.single.name, "Mail");
        expect(hers.scope.read(invite), const Invite.idle());
      },
    );
  });
}
