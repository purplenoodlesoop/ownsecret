import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/foundation.dart";
import "package:ownsecret/transfer/model/imported.dart";
import "package:ownsecret/transfer/model/keepass_asked.dart";
import "package:ownsecret/transfer/model/keepass_reader.dart";

enum KeepassKind {
  kdbx,
  kdb;

  static const _signature = 0x9AA2D903;

  static const _kdbSignature = 0xB54BFB65;

  static const _kdbxSignatures = ISetConst({0xB54BFB66, 0xB54BFB67});

  static KeepassKind? of(List<int> bytes) {
    if (bytes.length < 8) {
      return null;
    }
    final head = ByteData.sublistView(Uint8List.fromList(bytes), 0, 8);
    if (head.getUint32(0, Endian.little) != _signature) {
      return null;
    }
    final second = head.getUint32(4, Endian.little);
    if (second == _kdbSignature) {
      return KeepassKind.kdb;
    }
    return _kdbxSignatures.contains(second) ? KeepassKind.kdbx : null;
  }

  Future<IList<Imported>> read(
    List<int> bytes,
    String password, {
    DateTime? now,
  }) => compute(
    const KeepassReader().read,
    KeepassAsked(
      kind: this,
      bytes: bytes,
      password: password,
      now: now ?? DateTime.now().toUtc(),
    ),
  );
}
