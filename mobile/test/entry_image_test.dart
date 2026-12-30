import "dart:convert";
import "dart:typed_data";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/message_room.dart";
import "package:ownsecret/entries/model/sealing.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());
  final image = Bytes.of(const [1, 2, 3, 250, 251]);
  final pictured = EntryContent(
    name: "Passport",
    fields: IList<EntryField>([
      const EntryField(key: "Number", value: "X1"),
      EntryField.image(key: "Scan", image: image),
    ]),
  );

  Bytes ofLength(int length) => Bytes(Uint8List(length));

  group("a field", () {
    test("is a text field or an image field, and says which", () {
      final written = pictured.toJson()["fields"]! as List<Object?>;
      expect(written.cast<Map<String, Object?>>().map((one) => one["kind"]), [
        "text",
        "image",
      ]);
      expect(EntryContent.fromJson(pictured.toJson()), pictured);
    });

    test("carries its image's bytes as they were taken", () {
      final read = EntryContent.fromJson(
        jsonDecode(jsonEncode(pictured.toJson())) as Map<String, Object?>,
      );
      expect(read.fields.whereType<EntryImage>().single.image, image);
    });

    test("saying no kind is a text field", () {
      expect(
        EntryField.fromJson(const {"key": "Username", "value": "ann"}),
        const EntryField(key: "Username", value: "ann"),
      );
    });
  });

  group("content sealed before images", () {
    test("opens with its fields as they were", () async {
      final key = cipher.mintKey();
      final binding = cipher.entrySealBinding(
        accountId: "account",
        entryId: "entry",
        version: 3,
        formerly: true,
      );
      final before = await cipher.wrapWith(
        key,
        Bytes.of(
          utf8.encode(
            jsonEncode({
              "name": "Mail",
              "fields": [
                {"key": "Username", "value": "ann"},
                {"key": "Password", "value": "one\ntwo"},
              ],
            }),
          ),
        ),
        boundTo: binding,
      );
      expect(
        await cipher.openEntry(key, before, boundTo: binding),
        const EntryContent(
          name: "Mail",
          fields: IListConst([
            EntryField(key: "Username", value: "ann"),
            EntryField(key: "Password", value: "one\ntwo"),
          ]),
        ),
      );
    });
  });

  group("an entry holding an image", () {
    test("comes back sealed and opened exactly as it went in", () async {
      final key = cipher.mintKey();
      final sealed = await cipher.sealEntry(key, pictured);
      expect(await cipher.openEntry(key, sealed), pictured);
    });

    test("counts its image field and is found by that field's key", () {
      final entry = VaultEntry(
        entryId: "entry",
        content: pictured,
        sealedContent: ofLength(0),
        sealedEntryKey: ofLength(0),
        entryKey: EntryKey(ofLength(0)),
        keyCount: KeyMaterial.firstCount,
        listedAtMillis: 0,
        updatedAtMillis: 0,
        shared: false,
        version: 1,
        ownerAccountId: "account",
      );
      expect(entry.fieldCount, 2);
      expect(entry.answers("sca"), isTrue);
      expect(entry.answers("${image.value.first}"), isFalse);
    });
  });

  group("an entry's room in one message", () {
    test("is reckoned on the very length its sealing has", () async {
      final sealed = await cipher.sealedFor(
        entryKey: EntryKey(cipher.mintKey()),
        content: pictured,
        ownerAccountId: "account",
        entryId: "entry",
        version: 1,
      );
      expect(
        pictured.writeAsLargeAsAny("entry").sealedContent.length,
        sealed.length,
      );
    });

    test("holds an image well under what the server takes", () {
      final small = EntryDraft.of(EntryContent.blank)
          .grownWith(ofLength(1024 * 1024))
          .content;
      expect(small.fitsOneMessage("entry"), isTrue);
    });

    test("refuses an image that would carry the entry past it", () {
      final large = EntryDraft.of(EntryContent.blank)
          .grownWith(ofLength(MessageRoom.serverTakes * 3 ~/ 4))
          .content;
      expect(large.fitsOneMessage("entry"), isFalse);
    });

    test("counts the entry's other fields beside the image", () {
      final edge = EntryDraft.of(EntryContent.blank)
          .grownWith(ofLength(MessageRoom.serverTakes * 3 ~/ 4 - 96 * 1024));
      expect(edge.content.fitsOneMessage("entry"), isTrue);
      final crowded = edge.valued(0, "•" * (64 * 1024));
      expect(crowded.content.fitsOneMessage("entry"), isFalse);
    });
  });
}
