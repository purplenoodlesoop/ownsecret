import "dart:convert";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/devices/model/cut_off.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/undo/model/undo.dart";
import "package:ownsecret/undo/store/deleted.dart";
import "package:ownsecret/undo/store/history.dart";
import "package:ownsecret/undo/store/kept_days.dart";
import "package:ownsecret/undo/store/open_version.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/sharing.dart";
import "fake/signed_in.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

extension on Device {
  Future<void> changedTo(String entryId, EntryContent content) async {
    entrySaved(scope, (entryId: entryId, content: content));
    await untilListed(
      (held) =>
          held.any((one) => one.entryId == entryId && one.content == content),
    );
  }

  Future<HistoryKnown> historyOf(String entryId) => scope
      .fork(
        overrides: {
          history,
          historyAsked,
          openEntryId.overrideWith(Store<String>.accum((_) => entryId)),
        },
      )
      .until<History, HistoryKnown>(history);

  Future<EntryContent?> contentAt(String entryId, int version) async =>
      switch (await scope.versionOpened(entryId, version)) {
        VersionOpened(:final content) => content,
        VersionOpening() || VersionFailed() => null,
      };

  Future<DeletedKnown> gone() => scope
      .fork(overrides: {deleted, deletedAsked})
      .until<Deleted, DeletedKnown>(deleted);
}

void main() {
  final first = "Mail".named("Key", "swordfish");
  final second = "Mail".named("Key", "haddock");

  test("a save keeps what was there, and it opens again", () async {
    final (_, ann) = await HarnessFlows.withAnn();
    final id = await ann.device.saved(first, 1);
    expect((await ann.device.historyOf(id)).versions, isEmpty);

    await ann.device.changedTo(id, second);
    final known = await ann.device.historyOf(id);
    expect(known.versions.single.version.toInt(), 1);
    expect(await ann.device.contentAt(id, 1), first);
    expect(await ann.device.contentAt(id, 2), isNull);
  });

  test("what is kept is sealed under a key that nobody else gets, before and "
      "after the entry is shared", () async {
    final given = await Sharing.start(content: first);
    addTearDown(given.harness.stop);
    await given.hers.changedTo(given.entryId, second);
    await given.accepted();
    await given.hers.changedTo(given.entryId, first);

    final held = (given.ann.email, given.entryId);
    final kept = given.harness.world.kept[held]!;
    expect(kept.keys, [1, 2]);
    final his = given.his.entriesHeld.single.entryKey;
    for (final one in kept.values) {
      final key = await Harness.cipher.openOwnEntryKey(
        given.hers.signedIn.material,
        Bytes.of(one.sealedEntryKey),
        given.entryId,
      );
      expect(key, isNotNull);
      expect(key, isNot(his));
      expect(
        latin1.decode(one.sealedContent),
        isNot(anyOf(contains("swordfish"), contains("haddock"))),
      );
    }
    expect(
      await given.his.scope.versionOpened(given.entryId, 1),
      isA<VersionFailed>(),
    );
  });

  test("ending a share seals afresh and keeps no version, since nothing was "
      "changed", () async {
    final given = await Sharing.start(content: first);
    addTearDown(given.harness.stop);
    await given.accepted();
    shareDropped(given.his.scope, given.entryId);
    await given.hers.untilListed((held) => held.single.version == 2);
    expect(given.harness.world.kept, isEmpty);
  });

  test("a deleted entry comes back on every device, with its versions and "
      "shared with nobody", () async {
    final given = await Sharing.start(content: first);
    addTearDown(given.harness.stop);
    final laptop = given.harness.device(name: "Laptop", seed: 5);
    await laptop.scope.joinAs(given.hers.scope, given.ann.email);
    await given.hers.changedTo(given.entryId, second);
    await given.accepted();

    entryDeleted(given.hers.scope, given.entryId);
    await laptop.untilListed((held) => held.isEmpty);
    await given.his.untilListed((held) => held.isEmpty);
    final row = (await laptop.gone()).rows.single;
    expect(row.content, second);
    expect(row.daysLeft, 30);

    entryRestored(laptop.scope, given.entryId);
    await given.hers.untilListed((held) => held.length == 1);
    expect(given.hers.entriesHeld.single.content, second);
    expect(await given.hers.contentAt(given.entryId, 1), first);
    expect((await laptop.gone()).rows, isEmpty);
    expect(given.his.entriesHeld, isEmpty);
    await given.hers.changedTo(given.entryId, first);
  });

  test("of two devices that save, each keeps what it saves over", () async {
    final harness = await HarnessFlows.started();
    final (one, other, _) = await harness.twoDevices();
    final id = await one.saved(first, 1);
    await other.untilListed((held) => held.length == 1);
    await one.changedTo(id, second);
    await other.changedTo(id, "Mail".named("Key", "sole"));
    expect(await one.contentAt(id, 1), first);
    expect(await one.contentAt(id, 2), second);
  });

  test("a server from before is saved to and deleted from as ever", () async {
    final harness = await HarnessFlows.started();
    harness.world.keepsNothing.value = true;
    final device = (await harness.holderOn("ann@example.org")).device;
    final id = await device.saved(first, 1);
    await device.changedTo(id, second);
    expect(device.scope.read(keptDays), 0);
    entryDeleted(device.scope, id);
    await device.untilListed((held) => held.isEmpty);
    expect(harness.world.kept, isEmpty);
    expect(harness.world.deleted, isEmpty);
  });

  test("a cut-off seals the keys of what is kept afresh, and what was deleted "
      "still comes back", () async {
    final harness = await HarnessFlows.started();
    final (staying, going, phrase) = await harness.twoDevices();
    final kept = await staying.saved(first, 1);
    final dropped = await staying.saved("Router".named(), 2);
    await staying.changedTo(kept, second);
    entryDeleted(staying.scope, dropped);
    await staying.untilListed((held) => held.length == 1);
    final before = going.signedIn.material;

    staying.scope.cutOffWith(await staying.theOther(), phrase.text);
    await Harness.waitUntil(
      () => harness.world.accounts["ann@example.org"]!.devices.length == 1,
      "the device was never cut off",
    );
    await staying.scope.until<CutOff, CutOffNone>(cutOff);

    expect(await staying.contentAt(kept, 1), first);
    for (final versions in harness.world.kept.values) {
      for (final one in versions.values) {
        expect(
          await Harness.cipher.openOwnEntryKey(
            before,
            Bytes.of(one.sealedEntryKey),
            kept,
          ),
          isNull,
        );
      }
    }
    entryRestored(staying.scope, dropped);
    await staying.untilListed((held) => held.length == 2);
  });
}
