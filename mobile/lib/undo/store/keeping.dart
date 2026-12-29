import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/undo/model/versions.dart";

extension Keeping on StateSource {
  Future<bool> keepingVersion(
    Vault talking,
    KeyMaterial material,
    VaultEntry standing,
  ) async {
    if (material.isFormer || await talking.keptDays() == 0) {
      return false;
    }
    final version = await read(cipher).versionOf(material, standing);
    await talking.keepVersion(
      entryId: standing.entryId,
      version: standing.version,
      sealedContent: version.sealedContent,
      sealedEntryKey: version.sealedEntryKey,
    );
    return true;
  }
}
