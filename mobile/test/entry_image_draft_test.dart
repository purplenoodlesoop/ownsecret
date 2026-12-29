import "dart:typed_data";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/model/image_place.dart";
import "package:ownsecret/entries/model/message_room.dart";

void main() {
  final image = Bytes.of(const [1, 2, 3, 250, 251]);
  final pictured = EntryContent(
    name: "Passport",
    fields: IList<EntryField>([
      const EntryField(key: "Number", value: "X1"),
      EntryField.image(key: "Scan", image: image),
    ]),
  );

  Bytes ofLength(int length) => Bytes(Uint8List(length));

  group("an image field being edited", () {
    test("keeps its place, takes a key, and never takes a value", () {
      final edited = EntryDraft.of(EntryContent.blank).grownWith(image).grown;
      final imageId = edited.fields[1].id;
      final keyed = edited.keyed(imageId, "Scan").valued(imageId, "text");
      expect(keyed.content.fields.map((field) => field.runtimeType), [
        EntryText,
        EntryImage,
        EntryText,
      ]);
      expect(
        keyed.content.fields[1],
        EntryField.image(key: "Scan", image: image),
      );
    });

    test("takes a new image in its own place, keeping its key", () {
      final saved = EntryDraft.of(pictured);
      final imageId = saved.fields[1].id;
      final other = Bytes.of(const [9, 8, 7]);
      final replaced = saved.imaged(ImagePlace.replacing(imageId), other);
      expect(replaced.content.fields.length, pictured.fields.length);
      expect(
        replaced.content.fields[1],
        EntryField.image(key: "Scan", image: other),
      );
      expect(replaced.unsaved, isTrue);
      expect(
        saved.imaged(const ImagePlace.added(), other).content.fields.last,
        EntryField.image(image: other),
      );
    });

    test("refuses a replacement that would carry the entry past what the "
        "server takes", () {
      final saved = EntryDraft.of(pictured);
      final replaced = saved.imaged(
        ImagePlace.replacing(saved.fields[1].id),
        ofLength(MessageRoom.serverTakes * 3 ~/ 4),
      );
      expect(saved.content.fitsOneMessage("entry"), isTrue);
      expect(replaced.content.fitsOneMessage("entry"), isFalse);
    });

    test("is a change the save waits for, as is its deletion", () {
      final saved = EntryDraft.of(pictured);
      expect(saved.unsaved, isFalse);
      expect(saved.grownWith(image).unsaved, isTrue);
      expect(saved.without(saved.fields[1].id).unsaved, isTrue);
    });
  });
}
