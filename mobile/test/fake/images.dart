import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/foundation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/entries/model/image_taker.dart";

final class HeldImageTaker implements ImageTaker {
  HeldImageTaker();

  static final pixel = Bytes.of(const [
    0x89,
    0x50,
    0x4e,
    0x47,
    0x0d,
    0x0a,
    0x1a,
    0x0a,
    0x00,
    0x00,
    0x00,
    0x0d,
    0x49,
    0x48,
    0x44,
    0x52,
    0x00,
    0x00,
    0x00,
    0x01,
    0x00,
    0x00,
    0x00,
    0x01,
    0x08,
    0x06,
    0x00,
    0x00,
    0x00,
    0x1f,
    0x15,
    0xc4,
    0x89,
    0x00,
    0x00,
    0x00,
    0x0d,
    0x49,
    0x44,
    0x41,
    0x54,
    0x78,
    0x9c,
    0x63,
    0xf8,
    0xcf,
    0xc0,
    0xf0,
    0x1f,
    0x00,
    0x05,
    0x00,
    0x01,
    0xff,
    0x89,
    0x99,
    0x3d,
    0x1d,
    0x00,
    0x00,
    0x00,
    0x00,
    0x49,
    0x45,
    0x4e,
    0x44,
    0xae,
    0x42,
    0x60,
    0x82,
  ]);

  static final other = Bytes.of([...pixel.held, 0]);

  final ValueNotifier<bool> camera = ValueNotifier(false);

  final ValueNotifier<Bytes?> held = ValueNotifier(pixel);

  final ValueNotifier<IList<ImageOrigin>> asked = ValueNotifier(
    const IListConst([]),
  );

  @override
  bool get hasCamera => camera.value;

  @override
  Future<Bytes?> take(ImageOrigin origin) async {
    asked.value = asked.value.add(origin);
    return held.value;
  }
}
