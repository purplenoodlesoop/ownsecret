import "dart:io";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/transfer/model/keepass_database.dart";

extension Fixture on VaultEntry {
  static VaultEntry entry({
    String entryId = "one",
    String name = "",
    IList<EntryField> fields = const IListConst<EntryField>([]),
    int listedAtMillis = 0,
    bool shared = false,
    int version = 1,
    String ownerAccountId = "account",
  }) => VaultEntry(
    entryId: entryId,
    content: EntryContent(name: name, fields: fields),
    sealedContent: Bytes.of(const [1]),
    sealedEntryKey: Bytes.of(const [2]),
    entryKey: EntryKey(Bytes.of(const [3])),
    keyCount: KeyMaterial.firstCount,
    listedAtMillis: listedAtMillis,
    updatedAtMillis: listedAtMillis,
    shared: shared,
    version: version,
    ownerAccountId: ownerAccountId,
  );

  static VaultInvitation invitation({
    required String entryId,
    String name = "",
    int invitedAtMillis = 0,
  }) => VaultInvitation(
    entryId: entryId,
    fromEmail: "ann@example.org",
    name: name,
    invitedAtMillis: invitedAtMillis,
    sealedName: Bytes.of(const [4]),
    sealedEntryKey: Bytes.of(const [5]),
    fromIdentityKey: Bytes.of(const []),
    commitment: Bytes.of(const []),
    opening: Bytes.of(const []),
  );
}

extension KeepassFixture on KeepassKind {
  static const password = "open sesame";

  static List<int> database(String name) =>
      File("test/keepass/$name").readAsBytesSync();
}
