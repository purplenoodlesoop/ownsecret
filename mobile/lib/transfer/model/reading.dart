import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/transfer/model/export_file.dart";
import "package:ownsecret/transfer/model/imported.dart";
import "package:ownsecret/transfer/model/keepass_database.dart";
import "package:ownsecret/transfer/model/keepass_unreadable.dart";

part "reading.freezed.dart";

@freezed
sealed class Reading with _$Reading {
  const factory Reading.opened(IList<Imported> entries) = ReadingOpened;

  const factory Reading.refused(String reason) = ReadingRefused;

  static Future<Reading> ofKeepass(
    KeepassKind kind,
    Bytes bytes,
    String secret,
  ) async {
    try {
      return Reading.opened(await kind.read(bytes.value, secret));
    } on KeepassUnreadable catch (failure) {
      return Reading.refused(failure.reason);
    } on Object catch (_) {
      return const Reading.refused(KeepassUnreadable.unreadable);
    }
  }

  static Future<Reading> ofExport(
    Cipher cipher,
    ExportFile file,
    String secret,
  ) async {
    const refused = Reading.refused("That phrase does not open that file.");
    if (PhraseResult.parse(secret) case PhraseAccepted(:final phrase)) {
      final secrets = await cipher.accountSecretsOf(phrase);
      final opened = await Future.wait(
        file.entries.map(
          (entry) => file.isFormer
              ? cipher._openedFormerly(secrets.former.sealingSeed, entry)
              : cipher._opened(secrets.sealingSeed, entry),
        ),
      );
      return opened.contains(null)
          ? refused
          : Reading.opened(opened.nonNulls.toIList());
    }
    return refused;
  }
}

extension on Cipher {
  Future<Imported?> _opened(Bytes sealingSeed, ExportedEntry entry) async {
    final entryKey = await openSealed(
      sealingSeed,
      entry.sealedEntryKey,
      Purpose.exportKey(entry.id),
    );
    return _holding(entryKey, entry, exportBinding(entry.id));
  }

  Future<Imported?> _openedFormerly(Bytes sealingSeed, ExportedEntry entry) =>
      openFormerly(
        sealingSeed,
        entry.sealedEntryKey,
      ).then((entryKey) => _holding(entryKey, entry, null));

  Future<Imported?> _holding(
    Bytes? entryKey,
    ExportedEntry entry,
    Bytes? boundTo,
  ) async {
    final content = entryKey == null
        ? null
        : await openEntry(entryKey, entry.sealedContent, boundTo: boundTo);
    return content == null ? null : (id: entry.id, content: content);
  }
}
