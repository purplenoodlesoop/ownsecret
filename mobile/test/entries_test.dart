import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/search.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

void main() {
  group("an entry", () {
    test("saves with its name, key and value all left empty", () async {
      final (_, ann) = await HarnessFlows.withAnn();
      final phone = ann.device;
      entrySaved(phone.scope, (
        entryId: VaultEntry.mintId(Random(2)),
        content: EntryContent.blank,
      ));
      final held = await phone.untilListed((listed) => listed.length == 1);
      expect(held.single.title, VaultEntry.unnamed);
      expect(held.single.content.fields.length, 1);
    });

    test("comes back as it was written", () async {
      final (_, ann) = await HarnessFlows.withAnn();
      final phone = ann.device;
      await phone.saved("Mail".named("Username", "ann"), 2);
      expect(phone.entriesHeld.single.content, "Mail".named("Username", "ann"));
    });
  });

  group("the list", () {
    test("stands in name order, whenever an entry came into it", () async {
      final (_, ann) = await HarnessFlows.withAnn();
      final phone = ann.device;
      await phone.saved("Router".named(), 20);
      await phone.saved("bank".named(), 21);
      expect(phone.scope.entryRows.map((entry) => entry.title), [
        "bank",
        "Router",
      ]);
      await phone.saved("Anvil".named(), 22);
      expect(phone.scope.entryRows.map((entry) => entry.title), [
        "Anvil",
        "bank",
        "Router",
      ]);
    });
  });

  group("another device of the same account", () {
    test("is shown an entry without being touched", () async {
      final (harness, ann) = await HarnessFlows.withAnn();
      final phone = ann.device;
      final laptop = harness.device(name: "A laptop", seed: 2);
      await laptop.scope.joinAs(phone.scope, ann.email);
      await phone.saved("Mail".named(), 3);
      final held = await laptop.untilListed((listed) => listed.length == 1);
      expect(held.map((entry) => entry.content.name), ["Mail"]);
    });

    test("shows the later of two saves, as does the first", () async {
      final (harness, ann) = await HarnessFlows.withAnn();
      final phone = ann.device;
      final laptop = harness.device(name: "A laptop", seed: 2);
      await laptop.scope.joinAs(phone.scope, ann.email);
      final id = await phone.saved("First".named(), 4);
      await laptop.untilListed((listed) => listed.length == 1);
      entrySaved(laptop.scope, (entryId: id, content: "Second".named()));
      await laptop.untilListed(
        (listed) => listed.single.content.name == "Second",
      );
      await phone.untilListed(
        (listed) => listed.single.content.name == "Second",
      );
    });

    test("loses an entry the other deleted", () async {
      final (harness, ann) = await HarnessFlows.withAnn();
      final phone = ann.device;
      final laptop = harness.device(name: "A laptop", seed: 2);
      await laptop.scope.joinAs(phone.scope, ann.email);
      final id = await phone.saved("Mail".named(), 5);
      await laptop.untilListed((listed) => listed.length == 1);
      entryDeleted(phone.scope, id);
      await laptop.untilListed((listed) => listed.isEmpty);
      await phone.untilListed((listed) => listed.isEmpty);
    });
  });

  group("the key the entries were opened with", () {
    test("takes the entries with it when it is let go of", () async {
      final (_, ann) = await HarnessFlows.withAnn();
      final phone = ann.device;
      await phone.saved("Mail".named("Username", "swordfish"), 3);
      sessionSealed(phone.scope);
      await phone.scope.until<Entries, EntriesReading>(entries);
      expect(phone.entriesHeld, isEmpty);
    });
  });

  group("searching the list", () {
    test("lists what answers and nothing else", () async {
      final (_, ann) = await HarnessFlows.withAnn();
      final phone = ann.device;
      await phone.saved("Household mail".named("Username", "swordfish"), 6);
      await phone.saved("Bank".named(), 7);
      searchTyped(phone.scope, "SEHOLD");
      await Harness.waitUntil(
        () => phone.scope.entryRows.length == 1,
        "the search never came back to one entry",
      );
      expect(phone.scope.entryRows.single.content.name, "Household mail");
      searchTyped(phone.scope, "ERNAM");
      await Harness.waitUntil(
        () => phone.scope.entryRows.length == 1,
        "a field key never matched",
      );
      searchTyped(phone.scope, "swordfish");
      await Harness.waitUntil(
        () => phone.scope.entryRows.isEmpty,
        "a value was matched, and never should be",
      );
    });
  });

  group("with the server out of reach", () {
    test("the entries it holds still open and can be searched", () async {
      final (harness, ann) = await HarnessFlows.withAnn();
      final phone = ann.device;
      await phone.saved("Mail".named("Username", "ann"), 8);
      final again = harness.device(
        store: phone.store,
        cache: phone.cache,
        reachable: false,
      );
      await again.scope.until<Session, SessionSignedIn>(session);
      final held = await again.untilListed((listed) => listed.length == 1);
      expect(held.single.content, "Mail".named("Username", "ann"));
      searchTyped(again.scope, "mai");
      await Harness.waitUntil(
        () => again.scope.entryRows.length == 1,
        "what it kept could not be searched",
      );
    });

    test(
      "every change to the account is unavailable, with the reason",
      () async {
        final (harness, ann) = await HarnessFlows.withAnn();
        final again = harness.device(store: ann.device.store, reachable: false);
        final seen = await again.scope.until<Reach, ReachUnreachable>(reach);
        expect(seen, const Reach.unreachable(CallFailure.unreachableReason));
        expect(
          again.scope.read(accountChanges),
          const AccountChanges.blocked(CallFailure.unreachableReason),
        );
      },
    );
  });
}
