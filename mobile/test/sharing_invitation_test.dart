import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/store/search.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";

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

  group("an invitation", () {
    test("waits above his own entries, saying who sent it", () async {
      final Sharing(:ann, :his, :invited) = await started();
      await his.saved("His own".named(), 10);
      await invited();
      final waiting = his.invitations;
      expect(waiting.single.name, "Mail");
      expect(waiting.single.fromEmail, ann.email);
      expect(his.entriesHeld.map((entry) => entry.content.name), ["His own"]);
      expect(his.scope.invitedRows.single.title, "Mail");
      expect(his.scope.entryRows.single.content.name, "His own");
    });

    test("carries no field of the entry", () async {
      final Sharing(:his, :invited) = await started();
      await invited();
      expect(his.entriesHeld, isEmpty);
      expect(his.invitations.single.name, "Mail");
    });

    test("sits above his entries in the order they arrived", () async {
      final Sharing(:bob, :hers, :his, :entryId, :invited) = await started();
      final second = await hers.saved("Bank".named(), 11);
      await invited();
      inviteAsked(hers.scope, (entryId: second, email: bob.email));
      final waiting = await his.untilInvited((held) => held.length == 2);
      expect(waiting.map((one) => one.name), ["Mail", "Bank"]);
    });

    test("is listed by a search on its name and not on its address", () async {
      final Sharing(:ann, :his, :invited) = await started();
      await invited();
      searchTyped(his.scope, "MAI");
      await Harness.waitUntil(
        () => his.scope.invitedRows.length == 1,
        "the search never listed the invitation",
      );
      searchTyped(his.scope, ann.email);
      await Harness.waitUntil(
        () => his.scope.invitedRows.isEmpty,
        "the address was matched, and it is neither a name nor a field key",
      );
    });

    test("waits however long it takes, with nothing timing it out", () async {
      final Sharing(:harness, :his, :entryId, :invited) = await started();
      await invited();
      harness.world.expireJoins();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(his.invitations.single.entryId, entryId);
    });
  });

  group("accepting an invitation", () {
    test("puts the entry among his own by name, marked, whole", () async {
      final Sharing(:ann, :his, :entryId, :accepted) = await started();
      await his.saved("Zebra".named(), 10);
      await accepted();
      final held = await his.untilListed((listed) => listed.length == 2);
      expect(his.scope.entryRows.map((entry) => entry.title), [
        "Mail",
        "Zebra",
      ]);
      final taken = held.firstWhere((entry) => entry.entryId == entryId);
      expect(taken.shared, isTrue);
      expect(taken.content, "Mail".named("Username", "ann"));
      expect(his.invitations, isEmpty);
    });

    test("leaves him unable to write it or to see who holds it", () async {
      final Sharing(:his, :entryId, :accepted) = await started();
      await accepted();
      final talking = his.scope.read(vault)!;
      final held = his.entriesHeld.single;
      await expectLater(
        talking.write(
          entryId: entryId,
          sealedContent: held.sealedContent,
          version: held.version + 1,
        ),
        throwsA(isA<Object>()),
      );
      await expectLater(talking.sharesOf(entryId), throwsA(isA<Object>()));
    });
  });

  group("declining an invitation", () {
    test("leaves nothing of it with him", () async {
      final Sharing(:his, :entryId, :invited) = await started();
      await invited();
      shareDropped(his.scope, entryId);
      await his.untilInvited((waiting) => waiting.isEmpty);
      expect(his.entriesHeld, isEmpty);
    });

    test("takes it off the owner's list, saying nothing of how", () async {
      final Sharing(:hers, :his, :entryId, :invited, :sharesOn) =
          await started();
      await invited();
      final shares = sharesOn(hers);
      await shares.until<Recipients, RecipientsKnown>(
        recipients,
        where: (held) => held.held.length == 1,
      );
      shareDropped(his.scope, entryId);
      final after = await shares.until<Recipients, RecipientsKnown>(
        recipients,
        where: (held) => held.held.isEmpty,
      );
      expect(after.held, isEmpty);
    });
  });
}
