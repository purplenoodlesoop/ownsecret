import "dart:convert";
import "dart:typed_data";

import "package:crypto/crypto.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:kpasslib/kpasslib.dart";
import "package:ownsecret/transfer/model/imported.dart";
import "package:ownsecret/transfer/model/keepass_entry.dart";
import "package:ownsecret/transfer/model/keepass_kdb_field.dart";
import "package:ownsecret/transfer/model/keepass_unreadable.dart";

typedef KdbRecord = ({IMap<int, Uint8List> fields, int end});

final class Kdb {
  Kdb._(this._plain) : _view = ByteData.sublistView(_plain);

  static const _headerLength = 124;
  static const _aesFlag = 2;
  static const _endOfRecord = 0xFFFF;
  static const _uuidField = 0x0001;
  static const _titleField = 0x0004;
  static const _urlField = 0x0005;
  static const _usernameField = 0x0006;
  static const _passwordField = 0x0007;
  static const _notesField = 0x0008;
  static const _expiryField = 0x000C;
  static const _attachmentNameField = 0x000D;

  static const _unreadable = KeepassUnreadable(KeepassUnreadable.unreadable);
  static const _refused = KeepassUnreadable(KeepassUnreadable.wrongPassword);

  final Uint8List _plain;

  final ByteData _view;

  static IList<Imported> read(
    List<int> bytes,
    String password, {
    DateTime? now,
  }) {
    final whole = Uint8List.fromList(bytes);
    if (whole.length < _headerLength) {
      throw _unreadable;
    }
    final header = ByteData.sublistView(whole, 0, _headerLength);
    if (header.getUint32(8, Endian.little) & _aesFlag == 0) {
      throw const KeepassUnreadable(
        "That database is locked with a cipher this app does not read.",
      );
    }
    final opened = Kdb._(
      _opened(
        payload: Uint8List.sublistView(whole, _headerLength),
        master: _masterKey(
          password,
          Uint8List.sublistView(whole, 16, 32),
          Uint8List.sublistView(whole, 88, 120),
          header.getUint32(120, Endian.little),
        ),
        iv: Uint8List.sublistView(whole, 32, 48),
        contentsHash: Uint8List.sublistView(whole, 56, 88),
      ),
    );
    return opened._entries(
      groups: header.getUint32(48, Endian.little),
      entries: header.getUint32(52, Endian.little),
      now: now ?? DateTime.now().toUtc(),
    );
  }

  static Uint8List _opened({
    required Uint8List payload,
    required Uint8List master,
    required Uint8List iv,
    required Uint8List contentsHash,
  }) {
    if (payload.isEmpty || payload.length % 16 != 0) {
      throw _unreadable;
    }
    final padded = Crypto.engine
        .createAes256(key: master)
        .decryptCbc(data: payload, iv: Uint8List.fromList(iv), padding: false);
    final padding = padded.last;
    if (padding < 1 || padding > 16 || padding > padded.length) {
      throw _refused;
    }
    final plain = Uint8List.sublistView(padded, 0, padded.length - padding);
    if (!_same(sha256.convert(plain).bytes, contentsHash)) {
      throw _refused;
    }
    return plain;
  }

  static Uint8List _masterKey(
    String password,
    Uint8List masterSeed,
    Uint8List transformSeed,
    int rounds,
  ) {
    final hashed = sha256.convert(utf8.encode(password)).bytes;
    final left = Uint8List.fromList(hashed.sublist(0, 16));
    final right = Uint8List.fromList(hashed.sublist(16, 32));
    Crypto.engine.createAes256(key: Uint8List.fromList(transformSeed))
      ..transformBlock(data: left, rounds: rounds)
      ..transformBlock(data: right, rounds: rounds);
    final transformed = sha256.convert(left + right).bytes;
    return Uint8List.fromList(sha256.convert(masterSeed + transformed).bytes);
  }

  IList<Imported> _entries({
    required int groups,
    required int entries,
    required DateTime now,
  }) {
    final afterGroups = Iterable<int>.generate(groups)
        .fold(0, (at, _) => _recordAt(at).end);
    return Iterable<int>.generate(entries)
        .fold<({int at, IList<Imported> read})>(
          (at: afterGroups, read: const IListConst<Imported>([])),
          (held, _) {
            final record = _recordAt(held.at);
            final imported = _importedFrom(record.fields, now);
            return (
              at: record.end,
              read: imported == null ? held.read : held.read.add(imported),
            );
          },
        )
        .read;
  }

  KdbRecord _recordAt(
    int at, [
    IMap<int, Uint8List> fields = const IMapConst({}),
  ]) {
    if (at + 6 > _plain.length) {
      throw _unreadable;
    }
    final type = _view.getUint16(at, Endian.little);
    final length = _view.getUint32(at + 2, Endian.little);
    final from = at + 6;
    if (from + length > _plain.length) {
      throw _unreadable;
    }
    return type == _endOfRecord
        ? (fields: fields, end: from + length)
        : _recordAt(
            from + length,
            fields.add(
              type,
              Uint8List.sublistView(_plain, from, from + length),
            ),
          );
  }

  static Imported? _importedFrom(IMap<int, Uint8List> fields, DateTime now) {
    final title = fields[_titleField].text;
    final username = fields[_usernameField].text;
    final url = fields[_urlField].text;
    if (title == "Meta-Info" &&
        username == "SYSTEM" &&
        url == r"$" &&
        fields[_attachmentNameField].text.isNotEmpty) {
      return null;
    }
    final expiry = fields[_expiryField].moment;
    if (expiry != null && expiry.isBefore(now)) {
      return null;
    }
    final uuid = fields[_uuidField];
    if (uuid == null) {
      throw _unreadable;
    }
    return KeepassEntry(
      uuid: uuid.toIList(),
      title: title,
      username: username,
      password: fields[_passwordField].text,
      url: url,
      notes: fields[_notesField].text,
    ).imported;
  }

  static bool _same(List<int> left, List<int> right) =>
      left.length == right.length &&
      Iterable<int>.generate(left.length).every((at) => left[at] == right[at]);
}
