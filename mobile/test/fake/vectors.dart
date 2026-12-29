import "dart:io";
import "dart:typed_data";

import "package:ownsecret/cipher/model/bytes.dart";

extension Vectors on String {
  List<List<String>> get vectors =>
      File("vectors/$this")
          .readAsLinesSync()
          .where((line) => line.trim().isNotEmpty && !line.startsWith("#"))
          .map((line) => line.split(" "))
          .toList();

  String get plain => this == "-" ? "" : this;

  Bytes get unhex => Bytes.of(
    Iterable<int>.generate(
      plain.length ~/ 2,
      (pair) => int.parse(plain.substring(pair * 2, pair * 2 + 2), radix: 16),
    ).toList(),
  );
}

extension Hex on Uint8List {
  String get hex =>
      map((byte) => byte.toRadixString(16).padLeft(2, "0")).join();
}
