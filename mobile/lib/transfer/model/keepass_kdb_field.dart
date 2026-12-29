import "dart:convert";
import "dart:typed_data";

import "package:ownsecret/transfer/model/keepass_unreadable.dart";

extension KdbField on Uint8List? {
  String get text {
    final field = this;
    if (field == null || field.isEmpty) {
      return "";
    }
    final end = field.last == 0 ? field.length - 1 : field.length;
    try {
      return utf8.decode(Uint8List.sublistView(field, 0, end));
    } on FormatException catch (_) {
      throw const KeepassUnreadable(KeepassUnreadable.unreadable);
    }
  }

  DateTime? get moment {
    final field = this;
    if (field == null || field.length != 5) {
      return null;
    }
    final month = ((field[1] & 0x03) << 2) | (field[2] >> 6);
    final day = (field[2] >> 1) & 0x1F;
    if (month < 1 || month > 12 || day < 1 || day > 31) {
      return null;
    }
    return DateTime.utc(
      (field[0] << 6) | (field[1] >> 2),
      month,
      day,
      ((field[2] & 0x01) << 4) | (field[3] >> 4),
      ((field[3] & 0x0F) << 2) | (field[4] >> 6),
      field[4] & 0x3F,
    );
  }
}
