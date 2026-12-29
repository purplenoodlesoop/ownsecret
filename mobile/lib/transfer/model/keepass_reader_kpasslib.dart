import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:kpasslib/kpasslib.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/transfer/model/imported.dart";
import "package:ownsecret/transfer/model/keepass_asked.dart";
import "package:ownsecret/transfer/model/keepass_database.dart";
import "package:ownsecret/transfer/model/keepass_entry.dart";
import "package:ownsecret/transfer/model/keepass_kdb.dart";
import "package:ownsecret/transfer/model/keepass_unreadable.dart";

final class KeepassReader {
  const KeepassReader();

  Future<IList<Imported>> read(
    KeepassAsked asked,
  ) async => switch (asked.kind) {
    KeepassKind.kdb => Kdb.read(asked.bytes, asked.password, now: asked.now),
    KeepassKind.kdbx => await _readKdbx(asked.bytes, asked.password, asked.now),
  };

  static Future<IList<Imported>> _readKdbx(
    List<int> bytes,
    String password,
    DateTime now,
  ) async {
    final database = await _opened(bytes, password);
    final binned = database.meta.recycleBinEnabled
        ? database.getGroup(uuid: database.meta.recycleBinUuid)
        : null;
    final thrownAway =
        binned?.allEntries.map((entry) => entry.uuid).toISet() ??
        const ISetConst({});
    return database.root.allEntries
        .where(
          (entry) =>
              !thrownAway.contains(entry.uuid) && !entry._pastExpiry(now),
        )
        .map((entry) => entry._imported)
        .toIList();
  }

  static Future<KdbxDatabase> _opened(List<int> bytes, String password) async {
    try {
      return await KdbxDatabase.fromBytes(
        data: bytes,
        credentials: KdbxCredentials(
          password: ProtectedData.fromString(password),
        ),
      );
    } on InvalidCredentialsError catch (_) {
      throw const KeepassUnreadable(KeepassUnreadable.wrongPassword);
    } on KdbxError catch (_) {
      throw const KeepassUnreadable(KeepassUnreadable.wrongPassword);
    } on Object catch (_) {
      throw const KeepassUnreadable(KeepassUnreadable.unreadable);
    }
  }
}

extension on KdbxEntry {
  bool _pastExpiry(DateTime now) {
    final expiry = times.expiry.time;
    return times.expires && expiry != null && expiry.isBefore(now);
  }

  String _text(String key) => fields[key]?.text ?? "";

  Imported get _imported => KeepassEntry(
    uuid: uuid.bytes.toIList(),
    title: _text(KeepassEntry.titleKey),
    username: _text(KeepassEntry.usernameKey),
    password: _text(KeepassEntry.passwordKey),
    url: _text(KeepassEntry.urlKey),
    notes: _text(KeepassEntry.notesKey),
    strings: fields.entries
        .where((field) => !KeepassEntry.ownKeys.contains(field.key))
        .map((field) => EntryText(key: field.key, value: field.value.text))
        .toIList(),
  ).imported;
}
