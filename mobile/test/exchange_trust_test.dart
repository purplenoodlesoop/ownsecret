import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/contacts/model/contacts_held.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";

import "fake/entries.dart";
import "fake/exchange_steps.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/sharing.dart";
import "fake/steps.dart";

void main() {
  Future<Sharing> started() async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    return given;
  }

  Future<Sharing> exchanged() async {
    final given = await started();
    await given.invited();
    await given.digitsOf(given.bob.email);
    await given.bothRemember();
    return given;
  }

  test("a server that puts a key of its own in place of his, choosing every "
      "value it passes between them, leaves the two screens apart", () async {
    final given = await started();
    final Sharing(:harness, :bob) = given;
    harness.world.interloper.value = await Interloper.against(
      bob.email,
      Harness.cipher,
    );
    await given.invited();
    final digits = await given.digitsOf(bob.email);
    expect(digits.hers, isNot(digits.his));
  });

  group("inviting a user whose key has changed since it was remembered", () {
    test("fails saying so, and sends nothing of the entry", () async {
      final given = await exchanged();
      final Sharing(:harness, :ann, :bob, :hers, :his) = given;
      final second = await hers.saved("Bank".named("Pin", "1"), 11);
      await harness.world.reidentified(bob.email);
      expect(
        await given.invitedFrom(hers, second, bob.email),
        Invite.keyChanged(entryId: second, email: bob.email),
      );
      expect(harness.world.sharedOf((ann.email, second)), isEmpty);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(his.invitations.map((one) => one.entryId), [given.entryId]);
    });

    test("fails the other way round too", () async {
      final given = await exchanged();
      final Sharing(:harness, :ann, :bob, :his) = given;
      final his0 = await his.saved("Shop".named("User", "bob"), 12);
      await harness.world.reidentified(ann.email);
      expect(
        await given.invitedFrom(his, his0, ann.email),
        Invite.keyChanged(entryId: his0, email: ann.email),
      );
      expect(harness.world.sharedOf((bob.email, his0)), isEmpty);
    });

    test("is refused a reseal, which sends nothing", () async {
      final given = await exchanged();
      final Sharing(:harness, :ann, :bob, :hers, :his, :entryId) = given;
      final carl = await harness.holderOn("carl@example.org", seed: 3);
      invitationAccepted(his.scope, entryId);
      await his.untilListed((held) => held.length == 1);
      expect(
        await given.invitedFrom(hers, entryId, carl.email),
        const Invite.idle(),
      );
      await Harness.waitUntil(
        () =>
            given.shareOf(ann.email, entryId, carl.email)?.opening.isNotEmpty ??
            false,
        "her part for him was never revealed",
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));
      final version = harness.world.entries[(ann.email, entryId)]!.version;
      await harness.world.reidentified(bob.email);
      revokeAsked(hers.scope, (entryId: entryId, email: carl.email));
      await hers.scope.until<Invite, InviteFailed>(invite);
      expect(
        hers.scope.read(invite),
        Invite.failed(const ShareRefusal.keyChanged().reason),
      );
      expect(harness.world.sharedOf((ann.email, entryId)).keys, {
        bob.email,
        carl.email,
      });
      expect(harness.world.entries[(ann.email, entryId)]!.version, version);
      await carl.device.dispose();
    });
  });

  test(
    "what the server holds of the remembered keys reads as nothing",
    () async {
      final given = await exchanged();
      final Sharing(:harness, :ann, :bob, :hers) = given;
      final sealed = harness.world.contacts[ann.email]!.sealed;
      final bobKey = harness.world.byEmail(bob.email)!.identity.signingKey;
      expect(String.fromCharCodes(sealed), isNot(contains(bob.email)));
      expect(String.fromCharCodes(sealed), isNot(contains("bob")));
      expect(_holds(sealed, bobKey), isFalse);
      expect(_holds(sealed, bobKey.sublist(0, 8)), isFalse);

      final flipped = [...sealed]..[sealed.length - 1] ^= 1;
      harness.world.contacts[ann.email] = SealedContacts(
        version: harness.world.contacts[ann.email]!.version,
        sealed: flipped,
      );
      contactsAsked(hers.scope);
      final said = await hers.scope.until<ContactsHeld, ContactsUnread>(
        contacts,
      );
      expect(said.reason, const ShareRefusal.contactsUnopenable().reason);
      final second = await hers.saved("Bank".named("Pin", "1"), 11);
      expect(
        await given.invitedFrom(hers, second, bob.email),
        Invite.failed(const ShareRefusal.contactsUnopenable().reason),
      );
      expect(harness.world.sharedOf((ann.email, second)), isEmpty);
    },
  );
}

bool _holds(List<int> haystack, List<int> needle) =>
    Iterable<int>.generate(haystack.length - needle.length + 1).any(
      (at) =>
          Iterable<int>.generate(needle.length)
              .every((offset) => haystack[at + offset] == needle[offset]),
    );
