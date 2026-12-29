import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/entry.dart";

import "fake/fixtures.dart";

void main() {
  String titleOfRow(ListRow row) => switch (row) {
    InvitedRow(:final invitation) => invitation.title,
    ListedRow(:final entry) => entry.title,
    UnopenedRow(:final sealed) => sealed.entryId,
  };

  group("a row of the list", () {
    test("reads as the entry's name", () {
      expect(Fixture.entry(name: "Mail").title, "Mail");
    });

    test("reads as a placeholder where the entry has no name", () {
      expect(Fixture.entry().title, VaultEntry.unnamed);
      expect(Fixture.entry(name: "   ").title, VaultEntry.unnamed);
    });
  });

  group("a search", () {
    final entry = Fixture.entry(
      name: "Household mail",
      fields: const IListConst([EntryField(key: "Username", value: "secret")]),
    );

    test("matches part of a name in the other case", () {
      expect(entry.answers("SEHOLD"), isTrue);
    });

    test("matches part of a field key in the other case", () {
      expect(entry.answers("ERNAM"), isTrue);
    });

    test("never matches a value", () {
      expect(entry.answers("secret"), isFalse);
    });

    test("matches everything when nothing is being searched for", () {
      expect(entry.answers("  "), isTrue);
    });
  });

  group("the list", () {
    test("is in the order entries entered it", () {
      final ordered = Entries.inListOrder([
        Fixture.entry(entryId: "c", listedAtMillis: 3),
        Fixture.entry(entryId: "a", listedAtMillis: 1),
        Fixture.entry(entryId: "b", listedAtMillis: 2),
      ]);
      expect(ordered.map((entry) => entry.entryId), ["a", "b", "c"]);
    });

    test("stands in the order of the names its rows show, ignoring case", () {
      final rows = Entries.read(
        entries: Entries.inListOrder([
          Fixture.entry(entryId: "c", name: "router", listedAtMillis: 1),
          Fixture.entry(entryId: "a", name: "Bank", listedAtMillis: 2),
          Fixture.entry(entryId: "b", name: "mail", listedAtMillis: 3),
        ]),
      ).rowsFor("");
      expect(rows.whereType<ListedRow>().map((row) => row.entry.title), [
        "Bank",
        "mail",
        "router",
      ]);
    });

    test("leaves two rows reading alike in the order they came in", () {
      final ordered = Entries.inNameOrder([
        Fixture.entry(entryId: "a", name: "Mail", listedAtMillis: 1),
        Fixture.entry(entryId: "b", name: "mail", listedAtMillis: 2),
        Fixture.entry(entryId: "c", name: "MAIL", listedAtMillis: 3),
      ]);
      expect(ordered.map((entry) => entry.entryId), ["a", "b", "c"]);
    });

    test("sorts an entry with no name under the placeholder it shows", () {
      final ordered = Entries.inNameOrder([
        Fixture.entry(entryId: "z", name: "Zebra"),
        Fixture.entry(entryId: "u"),
        Fixture.entry(entryId: "t", name: "Tools"),
      ]);
      expect(ordered.map((entry) => entry.title), [
        "Tools",
        VaultEntry.unnamed,
        "Zebra",
      ]);
    });

    test("holds the invitations above the entries, in the order they came", () {
      final rows = Entries.read(
        entries: Entries.inListOrder([
          Fixture.entry(entryId: "a", name: "Bank"),
        ]),
        invitations: Entries.inArrivalOrder([
          Fixture.invitation(entryId: "x", name: "Router", invitedAtMillis: 1),
          Fixture.invitation(entryId: "y", name: "Anvil", invitedAtMillis: 2),
        ]),
      ).rowsFor("");
      expect(rows.map(titleOfRow), ["Router", "Anvil", "Bank"]);
    });

    test("counts a row's fields, the ones left empty with the rest", () {
      expect(Fixture.entry().fieldCount, 0);
      expect(
        Fixture.entry(
          fields: const IListConst([
            EntryField(key: "Username", value: "ann"),
            EntryField(),
          ]),
        ).fieldCount,
        2,
      );
    });

    test("tells an owned entry from a shared one of the same identity", () {
      final held = Entries.read(
        entries: Entries.inListOrder([
          Fixture.entry(name: "mine"),
          Fixture.entry(name: "theirs", shared: true),
        ]),
      );
      expect(held.entry("one", shared: false)?.content.name, "mine");
      expect(held.entry("one", shared: true)?.content.name, "theirs");
      expect(held.owned.map((entry) => entry.content.name), ["mine"]);
    });

    test("holds two entries that share a name apart", () {
      final held = Entries.read(
        entries: Entries.inListOrder([
          Fixture.entry(entryId: "a", name: "Mail", listedAtMillis: 1),
          Fixture.entry(entryId: "b", name: "Mail", listedAtMillis: 2),
        ]),
      );
      expect(held.entry("a", shared: false)?.entryId, "a");
      expect(held.entry("b", shared: false)?.entryId, "b");
    });
  });
}
