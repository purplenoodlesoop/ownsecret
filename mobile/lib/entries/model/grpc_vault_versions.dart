import "package:fixnum/fixnum.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart" as pb;

mixin GrpcVaultVersions implements Vault {
  Future<T> calling<T>(
    Future<T> Function(OwnSecretClient client) call, {
    bool settling = false,
  });

  @override
  Future<int> keptDays() => calling((client) => client.keptDays());

  @override
  Future<void> keepVersion({
    required String entryId,
    required int version,
    required Bytes sealedContent,
    required Bytes sealedEntryKey,
  }) => calling(
    (client) => client.entries.keepVersion(
      pb.KeepVersionRequest(
        entryId: entryId,
        version: Int64(version),
        sealedContent: sealedContent.value,
        sealedEntryKey: sealedEntryKey.value,
      ),
      options: client.unary(),
    ),
  );

  @override
  Future<pb.ListVersionsResponse> versions({String entryId = ""}) => calling(
    (client) => client.entries.listVersions(
      pb.ListVersionsRequest(entryId: entryId.isEmpty ? null : entryId),
      options: client.reading(),
    ),
  );

  @override
  Future<pb.ReadVersionResponse> readVersion({
    required String entryId,
    required int version,
  }) => calling(
    (client) => client.entries.readVersion(
      pb.ReadVersionRequest(entryId: entryId, version: Int64(version)),
      options: client.reading(),
    ),
  );

  @override
  Future<pb.Entry> restore(String entryId) => calling(
    (client) async => (await client.entries.restoreEntry(
      pb.RestoreEntryRequest(entryId: entryId),
      options: client.reading(),
    )).entry,
  );
}
