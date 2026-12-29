import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/contacts/store/digits.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";

import "fake/entries.dart";
import "fake/exchange_steps.dart";
import "fake/harness.dart";
import "fake/sharing.dart";
import "fake/steps.dart";

void main() {
  Future<Sharing> started() async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    return given;
  }

  group("an owner's first invitation to a user", () {
    test("shows the same six digits on both sides once he has taken it up, "
        "and goes on with no match confirmed", () async {
      final given = await started();
      final Sharing(:ann, :bob, :his, :entryId) = given;
      await given.invited();
      final digits = await given.digitsOf(bob.email);
      expect(digits.hers.length, Cipher.codeDigits);
      expect(digits.hers, digits.his);
      final share = given.shareOf(ann.email, entryId, bob.email)!;
      expect(share.commitment, isNotEmpty);
      expect(share.answer, isNotEmpty);
      expect(share.opening, isNotEmpty);
      expect(share.accepted, isFalse);

      invitationAccepted(his.scope, entryId);
      await his.untilListed((held) => held.length == 1);
      await his.scope.until<IMap<String, String>, IMap<String, String>>(
        invitationDigits,
        where: (held) => held.isEmpty,
      );
      final shares = given.sharesOn(given.hers);
      await shares.until<Recipients, RecipientsKnown>(
        recipients,
        where: (held) => held.held.single.accepted,
      );
      await shares.until<IMap<String, String>, IMap<String, String>>(
        recipientDigits,
        where: (held) => held.isEmpty,
      );
    });

    test("is revealed by any device of the owner's account", () async {
      final given = await started();
      final Sharing(:harness, :ann, :bob, :hers, :entryId) = given;
      final other = harness.device(name: "Hers too", seed: 5);
      await other.scope.joinAs(hers.scope, ann.email);
      await other.untilListed((held) => held.length == 1);
      await hers.dispose();
      inviteAsked(other.scope, (entryId: entryId, email: bob.email));
      await Harness.waitUntil(
        () =>
            given.shareOf(ann.email, entryId, bob.email)?.opening.isNotEmpty ??
            false,
        "no device of hers revealed the opening",
      );
      final shares = given.sharesOn(other);
      expect(
        await given.hersFor(shares, bob.email),
        await given.hisFor(given.his, entryId),
      );
    });

    test("is revealed once his part has arrived and not before", () async {
      final given = await started();
      final Sharing(:harness, :ann, :bob, :his, :hers, :entryId) = given;
      await his.dispose();
      inviteAsked(hers.scope, (entryId: entryId, email: bob.email));
      await Harness.waitUntil(
        () => given.shareOf(ann.email, entryId, bob.email) != null,
        "the invitation never landed",
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(given.shareOf(ann.email, entryId, bob.email)!.opening, isEmpty);

      final back = harness.device(name: "His again", seed: 6);
      await back.scope.recoveredWith(bob.phrase);
      final digits = await given.hisFor(back, entryId);
      expect(digits, await given.hersFor(given.sharesOn(hers), bob.email));
    });
  });

  group("a later invitation between the same two", () {
    test("shows no digits, either way round and from any device", () async {
      final given = await started();
      final Sharing(:harness, :ann, :bob, :hers, :his) = given;
      await given.invited();
      await given.digitsOf(bob.email);
      await given.bothRemember();

      final second = await hers.saved("Bank".named("Pin", "1"), 11);
      expect(
        await given.invitedFrom(hers, second, bob.email),
        isA<InviteIdle>(),
      );
      expect(given.shareOf(ann.email, second, bob.email)!.commitment, isEmpty);

      final his0 = await his.saved("Shop".named("User", "bob"), 12);
      expect(await given.invitedFrom(his, his0, ann.email), isA<InviteIdle>());
      expect(given.shareOf(bob.email, his0, ann.email)!.commitment, isEmpty);

      final other = harness.device(name: "Hers too", seed: 5);
      await other.scope.joinAs(hers.scope, ann.email);
      final third = await other.saved("Forum".named("Nick", "a"), 13);
      expect(
        await given.invitedFrom(other, third, bob.email),
        isA<InviteIdle>(),
      );
      expect(given.shareOf(ann.email, third, bob.email)!.commitment, isEmpty);
      await his.untilInvited((held) => held.length == 2);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(his.scope.read(invitationDigits).keys.toSet(), {given.entryId});
      await other.dispose();
    });
  });
}
