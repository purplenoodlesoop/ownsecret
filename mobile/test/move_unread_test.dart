import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/link/model/link_page.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/linking.dart";
import "fake/steps.dart";
import "support_move.dart";

void main() {
  final hers = [Family.bank, Family.wifi, Family.shop];

  group("a device with new keys that has not read the list under them", () {
    test(
      "opens what it kept when it is started again with no server",
      () async {
        final family = await Family.made();
        final unread = await Unread.after(family);
        expect(
          unread.device.entriesHeld.any((one) => one.sealedEntryKey.isPresent),
          isFalse,
        );
        await pumpEventQueue();
        unread.device.scope.dispose();
        unread.goesOn();

        final again = family.first.started(reachable: false);
        await again.untilReading(hers);
      },
    );

    test("saves and deletes what is there", () async {
      final family = await Family.made();
      final unread = await Unread.after(family);
      final changed = "Bank".named("Password", "changed");
      entrySaved(unread.device.scope, (entryId: "bank", content: changed));
      entryDeleted(unread.device.scope, "wifi");
      await unread.device.untilReading([changed, Family.shop]);
      unread.goesOn();
      final his = family.his.started();
      await his.untilReading([changed, Family.shop, Family.mail]);
      final second = family.second.started();
      await second.untilReading([changed, Family.shop]);
    });

    test("invites with the key that the entry has now", () async {
      final family = await Family.made();
      final Family(:ann, :bob) = family;
      final his = family.his.started();
      await family.untilRenewed(bob, 1);
      await his.moves(bob);
      final unread = await Unread.after(family);
      await unread.device.scope.after<Recipients, RecipientsKnown>(
        recipients,
        () => recipientsAsked(unread.device.scope, "wifi"),
      );
      inviteAsked(unread.device.scope, (entryId: "wifi", email: bob.email));
      await Harness.waitUntil(
        () => ann.world.sharedOf((ann.email, "wifi")).isNotEmpty,
        "nobody was invited",
      );
      await unread.device.scope.until<Invite, InviteIdle>(invite);
      unread.goesOn();
      await his.untilInvited((held) => held.any((one) => one.name == "Wifi"));
      invitationAccepted(his.scope, "wifi");
      await his.untilListed(
        (held) => held.any((one) => one.content == Family.wifi),
      );
    });

    test("makes a link that opens", () async {
      final family = await Family.made();
      final unread = await Unread.after(family);
      final address = await unread.device.linked("wifi");
      unread.goesOn();
      expect(
        await family.harness.opened(address),
        isA<LinkPageOpened>().having(
          (it) => it.content,
          "content",
          Family.wifi,
        ),
      );
    });

    test("reads the list again when the one it asked for was answered under "
        "the key before", () async {
      final family = await Family.made();
      final Family(harness: Harness(:faults), :ann) = family;
      final first = family.first.started();
      final second = family.second.started();
      await family.untilRenewed(ann, 2);
      await second.untilReading(hers);
      final list = Completer<void>();
      faults.slow["ListEntries"] = list.future;
      entriesReread(second.scope);
      await Harness.waitUntil(
        () => faults.slow.isEmpty,
        "the list was not asked for",
      );
      faults.unheard.add("Watch");
      await first.moves(ann);
      await second.untilMoved();
      list.complete();
      await second.untilListed(
        (held) => held.every((one) => one.sealedEntryKey.isPresent),
      );
      expect(second.scope.read(entries).shut, isEmpty);
      await second.untilReading(hers);
    });
  });
}
