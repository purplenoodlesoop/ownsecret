import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/transfer/model/export_file.dart";

extension Exporting on Cipher {
  Future<ExportFile> exported(
    AccountIdentity recovery,
    Iterable<VaultEntry> held,
  ) async => ExportFile(
    version: recovery.isFormer
        ? ExportFile.formerVersion
        : ExportFile.currentVersion,
    entries: IList(
      await Future.wait(held.map((entry) => _exported(recovery, entry))),
    ),
  );

  Future<ExportedEntry> _exported(
    AccountIdentity recovery,
    VaultEntry entry,
  ) async {
    final entryKey = mintKey();
    return ExportedEntry(
      id: entry.entryId,
      sealedEntryKey: recovery.isFormer
          ? await sealFormerly(recovery.sealingKey, entryKey)
          : await sealTo(
              recovery.sealingKey,
              entryKey,
              Purpose.exportKey(entry.entryId),
            ),
      sealedContent: await sealEntry(
        entryKey,
        entry.content,
        boundTo: recovery.isFormer ? null : exportBinding(entry.entryId),
      ),
    );
  }
}
