import "dart:typed_data";
import "dart:ui" as ui;

import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/codes/model/one_time_code.dart";
import "package:ownsecret/codes/model/qr_picture.dart";
import "package:ownsecret/codes/store/clock.dart";
import "package:ownsecret/entries/model/image_taking.dart";
import "package:ownsecret/entries/widget/entry_screen.dart";
import "package:zxing2/qrcode.dart";

import "fake/entries.dart";
import "fake/images.dart";
import "fake/screens.dart";
import "fake/steps.dart";
import "support_screens_entry.dart";
import "support_screens_link.dart";

void main() {
  const address = "otpauth://totp/Moss?secret=GEZDGNBVGY3TQOJQ&digits=8";

  Future<Bytes> qrOf(String text) async {
    final matrix = Encoder.encode(text, ErrorCorrectionLevel.m).matrix!;
    const dot = 9.0;
    final side = (matrix.width + 8) * dot;
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder)..translate(4 * dot, 4 * dot);
    for (final y in Iterable<int>.generate(matrix.height)) {
      for (final x in Iterable<int>.generate(matrix.width)) {
        if (matrix.get(x, y) == 1) {
          canvas.drawRect(
            Rect.fromLTWH(x * dot, y * dot, dot, dot),
            Paint()..color = Colors.black,
          );
        }
      }
    }
    final image = await recorder.endRecording().toImage(
      side.round(),
      side.round(),
    );
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    return Bytes(Uint8List.sublistView(png!));
  }

  testWidgets("a field with a secret shows its running code, and touching it "
      "copies the code", (tester) async {
    final copied = tester.copiesTaken();
    final stage = await tester.staged();
    final now = ValueNotifier(DateTime.utc(2030, 1, 1, 0, 0, 58));
    final code = OneTimeCode.ofAddress(address)!;
    await tester.runAsync(
      () => stage.hers.saved(
        const EntryContent(
          name: "Moss",
          fields: IListConst([EntryField(key: "Code", value: address)]),
        ),
        51,
      ),
    );
    final id = stage.hers.entriesHeld
        .singleWhere((one) => one.content.name == "Moss")
        .entryId;
    final scope = stage.hers.scope.fork(
      overrides: {
        clock.overrideWith(
          Store<DateTime Function()>.accum(
            (_) =>
                () => now.value,
          ),
        ),
      },
    );
    await tester.open(scope, EntryScreen(entryId: id));
    String grouped() {
      final said = code.at(now.value);
      return "${said.substring(0, 4)} ${said.substring(4)}";
    }

    final first = grouped();
    expect(find.text(first), findsOne);
    expect(find.text("2 s"), findsOne);
    expect(find.textContaining("GEZDGNBV"), findsNothing);

    now.value = now.value.add(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));
    expect(grouped(), isNot(first));
    expect(find.text(grouped()), findsOne);
    expect(find.text("30 s"), findsOne);

    await tester.tap(find.text("Code"));
    await tester.pump(const Duration(milliseconds: 20));
    expect(copied.single.arguments, code.at(now.value));

    await tester.tap(find.byTooltip("Show the secret"));
    await tester.pumpAndSettle();
    expect(find.text(address), findsOne);
    await tester.leave(stage);
  });

  testWidgets("a QR code is read from a picture, which is not kept, and a "
      "picture without one is refused", (tester) async {
    final stage = await tester.staged();
    await tester.changing(stage);
    await tester.tap(find.text("Add field"));
    await tester.pumpAndSettle();
    await tester.tap(find.text("One-time code"));
    await tester.pumpAndSettle();

    stage.hers.images.held.value = HeldImageTaker.pixel;
    await tester.ensureVisible(find.byTooltip("Read a QR code"));
    await tester.tap(find.byTooltip("Read a QR code"));
    await tester.settleUntil(() => ImageTaking.holdsNoCode.drawn);
    expect(find.text(ImageTaking.holdsNoCode), findsOne);

    stage.hers.images.held.value = await tester.runAsync(() => qrOf(address));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip("Read a QR code"));
    await tester.settleUntil(() => tester.fieldAt(4).controller.text != "");
    expect(tester.fieldAt(4).controller.text, address);
    expect(tester.shownAt(4), "•" * address.length);
    await tester.leave(stage);
  });

  testWidgets("a large picture gives its QR code as well", (tester) async {
    final read = await tester.runAsync(() async {
      final small = await qrOf(address);
      final codec = await ui.instantiateImageCodec(
        small.held,
        targetWidth: 3200,
      );
      final image = (await codec.getNextFrame()).image;
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      return Bytes(Uint8List.sublistView(png!)).qrText();
    });
    expect(read, address);
  });
}
