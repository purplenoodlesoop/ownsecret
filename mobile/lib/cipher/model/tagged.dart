import "dart:convert";
import "dart:typed_data";

extension type Tagged._(Uint8List bytes) implements Uint8List {
  factory Tagged(String purpose, List<Uint8List> parts) =>
      Tagged._laid("$domain$purpose", parts);

  factory Tagged.formerly(String purpose, List<Uint8List> parts) =>
      Tagged._laid("$formerDomain$purpose", parts);

  factory Tagged._laid(String label, List<Uint8List> parts) => Tagged._(
    Uint8List.fromList([
      for (final part in [text(label), ...parts]) ...[
        ...eight(part.length),
        ...part,
      ],
    ]),
  );

  static const domain = "ownsecret/v2/";

  static const formerDomain = "ownsecret/v1/";

  static const _half = 0x100000000;

  static Uint8List eight(int value) {
    final low = value % _half;
    return (ByteData(8)
          ..setUint32(0, (value - low) ~/ _half)
          ..setUint32(4, low))
        .buffer
        .asUint8List();
  }

  static int eightRead(Uint8List bytes) {
    final halves = ByteData.sublistView(bytes, 0, 8);
    return halves.getUint32(0) * _half + halves.getUint32(4);
  }

  static Uint8List text(String text) => Uint8List.fromList(utf8.encode(text));
}
