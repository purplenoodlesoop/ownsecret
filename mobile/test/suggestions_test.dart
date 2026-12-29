import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/contacts/model/contacts_held.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";

import "fake/exchange_steps.dart";
import "fake/harness.dart";
import "fake/held.dart";
import "fake/holder_steps.dart";
import "fake/sharing.dart";
import "fake/steps.dart";

extension on Scope {
  Future<List<String>> suggested(String typed, int count) async =>
      (await until<ContactsHeld, ContactsRead>(
        contacts,
        where: (held) => held.contacts.suggestionsFor(typed).length == count,
      )).contacts.suggestionsFor(typed).toList();
}

void main() {
  test("typing an address suggests every one the account has invited, from "
      "any device, a share that has ended included, and no other", () async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    final Sharing(:harness, :ann, :bob, :hers, :entryId) = given;
    final carl = await harness.holderOn("carl@example.org", seed: 3);
    final dave = await harness.holderOn("dave@example.org", seed: 4);
    expect(
      await given.invitedFrom(hers, entryId, bob.email),
      isA<InviteIdle>(),
    );
    expect(
      await given.invitedFrom(hers, entryId, carl.email),
      isA<InviteIdle>(),
    );
    revokeAsked(hers.scope, (entryId: entryId, email: carl.email));
    await Harness.waitUntil(
      () =>
          !harness.world.sharedOf((ann.email, entryId)).containsKey(carl.email),
      "the invitation to carl never ended",
    );

    final other = harness.device(name: "Hers too", seed: 5);
    await other.scope.joinAs(hers.scope, ann.email);
    final shares = given.sharesOn(other);
    expect(await shares.suggested("C", 1), [carl.email]);
    expect(await shares.suggested("EXAMPLE", 2), [bob.email, carl.email]);
    expect(await shares.suggested("dave", 0), isEmpty);
    expect(dave.email, isNot(isIn(await shares.suggested("e", 2))));
    await carl.device.dispose();
    await dave.device.dispose();
    await other.dispose();
  });

  test("the record starts from every address an entry is shared with or "
      "waits for when this lands", () async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    final Sharing(:harness, :ann, :bob, :hers, :entryId) = given;
    harness.world.shares[(ann.email, entryId)] = {
      bob.email: FakeShare(
        sealedEntryKey: const [1],
        sealedName: const [2],
        sharedAt: harness.world.now,
        accepted: false,
      ),
    };
    final shares = given.sharesOn(hers);
    expect(await shares.suggested("bob", 1), [bob.email]);
    expect(harness.world.contacts[ann.email], isNull);
  });

  test("two devices writing at once both land what they wrote", () async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    final Sharing(:harness, :ann, :hers) = given;
    final other = harness.device(name: "Hers too", seed: 5);
    await other.scope.joinAs(hers.scope, ann.email);
    await Future.wait([
      hers.scope.contactsBook!.change(
        (held) => held.invitedTo("one@example.org"),
      ),
      other.scope.contactsBook!.change(
        (held) => held.invitedTo("two@example.org"),
      ),
    ]);
    final record = await hers.scope.contactsBook!.fetch();
    expect(record.contacts.invited, {"one@example.org", "two@example.org"});
    expect(record.version, 2);
    await other.dispose();
  });
}
