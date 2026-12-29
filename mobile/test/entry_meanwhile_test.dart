import "dart:async";
import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/devices/model/cut_off.dart";
import "package:ownsecret/devices/model/cut_off_parts.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/write.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" hide Device;
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";

import "fake/entries.dart";
import "fake/exchange_steps.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/sharing.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

void main() {
  Future<Sharing> started() async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    return given;
  }

  group("an entry written on two devices at once", () {
    test("takes both saves, one after the other", () async {
      final harness = await HarnessFlows.started();
      final (first, second, _) = await harness.twoDevices();
      final id = await first.saved("Mail".named("Key", "0"), 4);
      await second.untilListed((listed) => listed.length == 1);
      entrySaved(first.scope, (entryId: id, content: "Mail".named("Key", "1")));
      entrySaved(second.scope, (
        entryId: id,
        content: "Mail".named("Key", "2"),
      ));
      final held = await first.untilListed((l) => l.single.version == 3);
      await second.untilListed((l) => l.single.version == 3);
      expect(second.entriesHeld.single.content, held.single.content);
      expect(first.scope.read(write), const Write.idle());
      expect(second.scope.read(write), const Write.idle());
    });

    test("keeps an edit made as its share is answered", () async {
      final Sharing(:harness, :ann, :hers, :his, :entryId, :invited) =
          await started();
      await invited();
      invitationAccepted(his.scope, entryId);
      entrySaved(hers.scope, (
        entryId: entryId,
        content: "Mail".named("Username", "edited"),
      ));
      await his.untilListed(
        (listed) =>
            listed.singleOrNull?.content == "Mail".named("Username", "edited"),
      );
      expect(harness.world.entries[(ann.email, entryId)]!.version, 2);
    });
  });

  group("a list that was read before a change and arrives after it", () {
    Future<void> late(
      Harness harness,
      Device device,
      Future<void> Function() change,
    ) async {
      final held = Completer<void>();
      harness.faults.slow["ListEntries"] = held.future;
      entriesReread(device.scope);
      await Harness.waitUntil(
        () => harness.faults.slow.isEmpty,
        "the list was not asked for",
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await change();
      held.complete();
      await Future<void>.delayed(const Duration(milliseconds: 400));
    }

    test("takes away no entry that was made meanwhile", () async {
      final harness = await HarnessFlows.started();
      final (first, _, _) = await harness.twoDevices();
      await late(harness, first, () async {
        await first.saved("Mail".named(), 4);
        await first.untilListed((listed) => listed.length == 1);
      });
      expect(first.entriesHeld.single.content.name, "Mail");
    });

    test("brings back neither an old version nor what was deleted", () async {
      final harness = await HarnessFlows.started();
      final (first, _, _) = await harness.twoDevices();
      final kept = await first.saved("Mail".named("Key", "0"), 4);
      final gone = await first.saved("Bank".named(), 5);
      await first.untilListed((listed) => listed.length == 2);
      await late(harness, first, () async {
        entrySaved(first.scope, (
          entryId: kept,
          content: "Mail".named("Key", "1"),
        ));
        entryDeleted(first.scope, gone);
        await first.untilListed((listed) => listed.singleOrNull?.version == 2);
      });
      expect(first.entriesHeld.single.content, "Mail".named("Key", "1"));
    });
  });

  group("the key of an entry", () {
    test("is another one after a share was dropped unseen", () async {
      final Sharing(:harness, :ann, :hers, :his, :entryId, :accepted) =
          await started();
      await accepted();
      final kept = his.entriesHeld.single;
      await hers.dispose();
      shareDropped(his.scope, entryId);
      await his.untilListed((listed) => listed.isEmpty);

      final again = harness.device(store: hers.store, cache: hers.cache);
      await again.scope.until<Reach, ReachReachable>(reach);
      await again.untilListed((listed) => listed.length == 1);
      entrySaved(again.scope, (
        entryId: entryId,
        content: "Mail".named("Username", "since"),
      ));
      await again.untilListed((listed) => listed.single.version > 1);
      expect(await harness.keptKeyOpens(kept, ann.email), isFalse);
    });
  });

  group("an entry that does not open", () {
    test("is counted and shown, and opens once it is saved again", () async {
      final harness = await HarnessFlows.started();
      final (first, second, _) = await harness.twoDevices();
      final id = await first.saved("Mail".named(), 4);
      await second.untilListed((listed) => listed.length == 1);
      final held = ("ann@example.org", id);
      final sound = harness.world.entries[held]!;
      harness.world.entries[held] = sound.rekeyed(
        Harness.cipher.mintKey().value,
      );
      entriesReread(second.scope);
      await Harness.waitUntil(
        () => second.scope.read(entries).shut.length == 1,
        "what does not open was left out in silence",
      );
      expect(second.scope.read(entriesHeldCount), 1);
      expect((second.scope.read(entries) as EntriesRead).rowsFor(""), [
        isA<UnopenedRow>(),
      ]);

      entrySaved(first.scope, (entryId: id, content: "Mail again".named()));
      await second.untilListed((listed) => listed.length == 1);
      expect(second.scope.read(entries).shut, isEmpty);
    });
  });

  group("inviting", () {
    test("again after withdrawing arrives again", () async {
      final given = await started();
      final Sharing(:bob, :hers, :his, :entryId, :invited) = given;
      await given.invited();
      await given.digitsOf(bob.email);
      await given.bothRemember();
      revokeAsked(hers.scope, (entryId: entryId, email: bob.email));
      await his.untilInvited((waiting) => waiting.isEmpty);
      await hers.scope.until<Invite, InviteIdle>(invite);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await invited();
      revokeAsked(hers.scope, (entryId: entryId, email: bob.email));
      await his.untilInvited((waiting) => waiting.isEmpty);
      await hers.scope.until<Invite, InviteIdle>(invite);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await invited();
    });

    test("a user whose account was made again goes on once their key is "
        "remembered anew, with digits", () async {
      final given = await started();
      final Sharing(:harness, :bob, :hers, :entryId) = given;
      await given.invited();
      await given.digitsOf(bob.email);
      await given.bothRemember();
      revokeAsked(hers.scope, (entryId: entryId, email: bob.email));
      await hers.scope.until<Invite, InviteIdle>(
        invite,
        where: (_) =>
            harness.world.sharedOf(("ann@example.org", entryId)).isEmpty,
      );
      await harness.world.reidentified(bob.email);
      inviteAsked(hers.scope, (entryId: entryId, email: bob.email));
      await hers.scope.until<Invite, InviteKeyChanged>(invite);

      inviteAnewAsked(hers.scope, (entryId: entryId, email: bob.email));
      await hers.scope.until<Invite, InviteIdle>(invite);
      final share = harness.world.sharedOf((
        "ann@example.org",
        entryId,
      ))[bob.email];
      expect(share!.commitment, isNotEmpty);
    });
  });

  group("a cut-off larger than one message", () {
    test("goes in parts that each fit", () {
      final entries = [
        for (final at in Iterable<int>.generate(5))
          ResealedEntry(entryId: "$at", sealedContent: List.filled(400, at)),
      ];
      final whole = CutOffDeviceRequest(deviceId: "gone", entries: entries);
      final parts = CutOffParts.of(whole, cutOffId: "one", room: 1700);
      expect(parts.staged.expand((part) => part.entries), entries);
      expect(parts.last.entries, isEmpty);
      expect(parts.last.cutOffId, "one");
      expect(parts.last.stagedEntries, 5);
      expect(parts.last.deviceId, "gone");
      expect(
        parts.staged.every((part) => part.writeToBuffer().length <= 1700),
        isTrue,
      );
      expect(
        CutOffParts.of(whole, cutOffId: "one"),
        CutOffParts(staged: const IListConst([]), last: whole),
      );
    });

    test("cuts the device off and keeps every entry", () async {
      final harness = await HarnessFlows.started();
      final (first, second, phrase) = await harness.twoDevices();
      final random = Random(5);
      final photo = Bytes.of(
        List<int>.generate(6 * 1024 * 1024, (_) => random.nextInt(256)),
      );
      for (final at in Iterable<int>.generate(3)) {
        await first.saved(
          EntryContent(
            name: "Photo $at",
            fields: IList([EntryField.image(image: photo)]),
          ),
          at,
        );
      }
      first.scope.cutOffWith(await first.theOther(), phrase.text);
      await Harness.waitUntil(
        () => harness.world.byEmail("ann@example.org")!.devices.length == 1,
        "the device was never cut off: ${first.scope.read(cutOff)}",
        within: const Duration(seconds: 90),
      );
      await first.scope.until<CutOff, CutOffNone>(cutOff);
      final held = await first.untilListed(
        (listed) => listed.length == 3 && listed.every((e) => e.version == 2),
      );
      expect(
        held.map((entry) => entry.content.name),
        containsAll(["Photo 0", "Photo 1", "Photo 2"]),
      );
      await second.dispose();
    }, timeout: const Timeout(Duration(minutes: 4)));
  });
}
