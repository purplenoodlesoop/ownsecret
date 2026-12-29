import "dart:typed_data";

import "package:caffeine/caffeine.dart";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/image_taker.dart";
import "package:ownsecret/entries/model/image_taking.dart";
import "package:ownsecret/entries/model/message_room.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/entries/widget/entry_screen.dart";
import "package:ownsecret/entries/widget/image_field.dart";

import "fake/images.dart";
import "fake/screens.dart";
import "fake/steps.dart";
import "support_screens_entry.dart";

extension on WidgetTester {
  Future<void> adding(String kind) async {
    await tap(find.text("Add field"));
    await pumpAndSettle();
    await tap(find.text(kind));
    await pumpAndSettle();
  }

  Finder get keyOfLastField => find
      .ancestor(of: find.text("Key"), matching: find.byType(TextFormField))
      .last;

  Bytes get shownImage => widget<ImageField>(find.byType(ImageField)).image;
}

void main() {
  testWidgets("with no camera, the control adds a text field or an image "
      "from a file", (tester) async {
    final stage = await tester.staged();
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    await tester.tap(find.text("Add field"));
    await tester.pumpAndSettle();
    expect(find.text("Text"), findsOneWidget);
    expect(find.text("Image"), findsOneWidget);
    expect(find.text("Camera"), findsNothing);
    await tester.tap(find.text("Text"));
    await tester.pumpAndSettle();
    expect(find.byType(EditableText), findsNWidgets(5));

    await tester.adding("Image");
    expect(stage.hers.images.asked.value, [ImageOrigin.file]);
    expect(find.byType(ImageField), findsOneWidget);
    expect(tester.saveOffered, isTrue);
    await tester.leave(stage);
  });

  testWidgets("with a camera, an image is offered from it and from a file", (
    tester,
  ) async {
    final stage = await tester.staged();
    stage.hers.images.camera.value = true;
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    await tester.adding("Image");
    expect(find.text("Camera"), findsOneWidget);
    expect(find.text("File"), findsOneWidget);
    await tester.tap(find.text("Camera"));
    await tester.pumpAndSettle();
    expect(stage.hers.images.asked.value, [ImageOrigin.camera]);
    expect(find.byType(ImageField), findsOneWidget);
    await tester.leave(stage);
  });

  testWidgets("an image too large for one message is refused, and the entry "
      "is as it was", (tester) async {
    final stage = await tester.staged();
    stage.hers.images.held.value = Bytes(
      Uint8List(MessageRoom.serverTakes * 3 ~/ 4),
    );
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    await tester.adding("Image");
    expect(find.text(ImageTaking.tooLarge), findsOneWidget);
    expect(find.byType(ImageField), findsNothing);
    expect(tester.saveOffered, isFalse);
    await tester.leave(stage);
  });

  testWidgets("an image shows on a tap, full width under its key, hides on "
      "the next, and carries an edit button and no copy or generate", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    await tester.adding("Image");
    expect(find.byType(Image), findsNothing);
    expect(find.byTooltip("Copy"), findsOneWidget);
    expect(find.byTooltip("Generate"), findsNothing);
    expect(find.byTooltip("Edit"), findsOneWidget);

    await tester.tap(find.byType(ImageField));
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsOneWidget);
    final key = tester.getRect(tester.keyOfLastField);
    final image = tester.getRect(find.byType(ImageField));
    expect(image.top, greaterThan(key.bottom));
    expect(image.left, key.left);
    expect(image.width, key.width);

    await tester.tap(find.byType(ImageField));
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsNothing);
    await tester.leave(stage);
  });

  testWidgets("the edit button replaces the image, from the camera or a file "
      "where both exist, and refuses one too large", (tester) async {
    final stage = await tester.staged();
    final images = stage.hers.images;
    images.camera.value = true;
    await tester.open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    await tester.adding("Image");
    await tester.tap(find.text("File"));
    await tester.pumpAndSettle();
    expect(tester.shownImage, HeldImageTaker.pixel);

    images.held.value = HeldImageTaker.other;
    await tester.tap(find.byTooltip("Edit"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Camera"));
    await tester.pumpAndSettle();
    expect(images.asked.value.last, ImageOrigin.camera);
    expect(find.byType(ImageField), findsOneWidget);
    expect(tester.shownImage, HeldImageTaker.other);

    images.held.value = Bytes(Uint8List(MessageRoom.serverTakes * 3 ~/ 4));
    await tester.tap(find.byTooltip("Edit"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("File"));
    await tester.pumpAndSettle();
    expect(find.text(ImageTaking.tooLarge), findsOneWidget);
    expect(tester.shownImage, HeldImageTaker.other);
    await tester.leave(stage);
  });

  testWidgets("the user an entry is shared with sees its image on a tap, "
      "cannot change it, and finds it hidden again on coming back", (
    tester,
  ) async {
    final stage = await tester.staged();
    await tester.runAsync(() async {
      entrySaved(stage.hers.scope, (
        entryId: stage.entryId,
        content: EntryContent(
          name: "Mail",
          fields: IList<EntryField>([
            const EntryField(key: "Username", value: "swordfish"),
            EntryField.image(key: "Scan", image: HeldImageTaker.pixel),
          ]),
        ),
      ));
      await stage.his.untilListed(
        (held) => held.any(
          (entry) => entry.content.fields.any((field) => field is EntryImage),
        ),
      );
    });
    final shared = EntryScreen(entryId: stage.entryId, shared: true);
    await tester.open(stage.his.scope, shared);
    expect(find.byType(ImageField), findsOneWidget);
    expect(find.text("Add field"), findsNothing);
    expect(find.byTooltip("Delete field"), findsNothing);
    expect(find.byTooltip("Edit"), findsNothing);
    expect(tester.fieldAt(3).readOnly, isTrue);

    await tester.tap(find.byType(ImageField));
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsOneWidget);

    await tester.tap(find.byTooltip("Back"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("open"));
    await tester.pumpAndSettle();
    expect(find.byType(ImageField), findsOneWidget);
    expect(find.byType(Image), findsNothing);
    await tester.leave(stage);
  });
}
