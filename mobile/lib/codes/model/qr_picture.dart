import "dart:ui" as ui;

import "package:flutter/foundation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:zxing2/qrcode.dart";

typedef Pixels = ({int width, int height, Uint8List rgba});

extension QrPicture on Bytes {
  static const _longestSide = 1400;

  Future<String?> qrText() async => compute(_read, await _pixels());

  Future<Pixels> _pixels() async {
    final codec = await ui.instantiateImageCodec(value);
    final picture = (await codec.getNextFrame()).image;
    final longest = picture.width > picture.height
        ? picture.width
        : picture.height;
    final scale = longest > _longestSide ? _longestSide / longest : 1.0;
    final width = (picture.width * scale).round();
    final height = (picture.height * scale).round();
    final whole = ui.Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble());
    final recorder = ui.PictureRecorder();
    ui.Canvas(recorder)
      ..drawRect(whole, ui.Paint()..color = const ui.Color(0xFFFFFFFF))
      ..drawImageRect(
        picture,
        ui.Rect.fromLTWH(
          0,
          0,
          picture.width.toDouble(),
          picture.height.toDouble(),
        ),
        whole,
        ui.Paint()..filterQuality = ui.FilterQuality.medium,
      );
    final drawn = await recorder.endRecording().toImage(width, height);
    final data = await drawn.toByteData();
    picture.dispose();
    drawn.dispose();
    codec.dispose();
    return (
      width: width,
      height: height,
      rgba: data!.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
    );
  }

  static String? _read(Pixels pixels) {
    final source = RGBLuminanceSource(
      pixels.width,
      pixels.height,
      Int32List.sublistView(pixels.rgba),
    );
    return _decoded(HybridBinarizer(source)) ??
        _decoded(GlobalHistogramBinarizer(source));
  }

  static String? _decoded(Binarizer seen) {
    try {
      return QRCodeReader()
          .decode(
            BinaryBitmap(seen),
            hints: DecodeHints()..put(DecodeHintType.tryHarder),
          )
          .text;
    } on Object catch (_) {
      return null;
    }
  }
}
