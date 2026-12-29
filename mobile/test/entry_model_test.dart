import "dart:math";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/reveal.dart";

void main() {
  group("a count on screen", () {
    test("reads as one of a thing, and as more of them", () {
      expect(0.counted("entry", "entries"), "0 entries");
      expect(1.counted("entry", "entries"), "1 entry");
      expect(2.counted("field", "fields"), "2 fields");
    });
  });

  group("the value that reads in the clear", () {
    test("is the one the cursor arrived at", () {
      expect((field: 1, has: true).revealedAfter(null), 1);
    });

    test("is none once the one that read has lost the cursor", () {
      expect((field: 1, has: false).revealedAfter(1), isNull);
    });

    test("is the one arrived at, whichever half of the move lands last", () {
      expect(
        (
          field: 1,
          has: false,
        ).revealedAfter((field: 2, has: true).revealedAfter(1)),
        2,
      );
      expect(
        (
          field: 2,
          has: true,
        ).revealedAfter((field: 1, has: false).revealedAfter(1)),
        2,
      );
    });
  });

  group("an entry's identity", () {
    test("is a different one every time", () {
      final minted = List<String>.generate(
        64,
        (_) => VaultEntry.mintId(Random.secure()),
      );
      expect(minted.toSet().length, minted.length);
    });
  });

  group("an entry being edited", () {
    test("opens with what a new entry opens with", () {
      final edited = EntryDraft.of(EntryContent.blank);
      expect(edited.name, "");
      expect(edited.fields.length, 1);
      expect(edited.fields.first.key, "");
      expect(edited.fields.first.value, "");
      expect(edited.changed, isFalse);
    });

    test("is changed as soon as anything is typed", () {
      expect(EntryDraft.of(EntryContent.blank).named("Mail").changed, isTrue);
    });

    test("holds nothing to save while it reads as it was last saved", () {
      final edited = EntryDraft.of(EntryContent.blank);
      expect(edited.unsaved, isFalse);
      expect(edited.named("Mail").unsaved, isTrue);
    });

    test("holds all of itself to save while the account does not hold it", () {
      final added = EntryDraft.fresh();
      expect(added.content, EntryContent.blank);
      expect(added.changed, isFalse);
      expect(added.unsaved, isTrue);
      expect(added.keptAs(added.content).unsaved, isFalse);
    });

    test("is unchanged again once what was written is taken as saved", () {
      final edited = EntryDraft.of(EntryContent.blank).named("Mail");
      expect(edited.keptAs(edited.content).changed, isFalse);
    });

    test("grows a field under the others and loses only the one taken", () {
      final edited = EntryDraft.of(EntryContent.blank).grown.grown;
      expect(edited.fields.length, 3);
      final kept = edited
          .keyed(edited.fields[1].id, "Username")
          .without(edited.fields[0].id);
      expect(kept.fields.length, 2);
      expect(kept.fields.first.key, "Username");
    });

    test("tells a field that its value was written from outside", () {
      final edited = EntryDraft.of(EntryContent.blank);
      final field = edited.fields.first.id;
      final generated = edited.generatedInto(field, "swordfish");
      expect(generated.fields.first.value, "swordfish");
      expect(generated.fields.first.revision, edited.fields.first.revision + 1);
    });

    test("writes what is on screen and nothing else", () {
      final edited = EntryDraft.of(EntryContent.blank)
          .named("Mail")
          .keyed(0, "Username")
          .valued(0, "ann");
      expect(
        edited.content,
        const EntryContent(
          name: "Mail",
          fields: IListConst([EntryField(key: "Username", value: "ann")]),
        ),
      );
    });
  });
}
