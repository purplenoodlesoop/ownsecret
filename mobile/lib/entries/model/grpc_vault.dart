import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:fixnum/fixnum.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/model/classified.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/entries/model/grpc_vault_devices.dart";
import "package:ownsecret/entries/model/grpc_vault_exchange.dart";
import "package:ownsecret/entries/model/grpc_vault_links.dart";
import "package:ownsecret/entries/model/grpc_vault_versions.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/share.pb.dart" as pb;

final class GrpcVault
    with GrpcVaultDevices, GrpcVaultExchange, GrpcVaultLinks, GrpcVaultVersions
    implements Vault {
  const GrpcVault({required this.latest});

  final OwnSecretClient Function() latest;

  @override
  Future<pb.ListEntriesResponse> list() => calling(
    (client) => client.entries.listEntries(
      pb.ListEntriesRequest(),
      options: client.reading(),
    ),
  );

  @override
  Future<pb.Entry> create({
    required String entryId,
    required Bytes sealedContent,
    required Bytes sealedEntryKey,
  }) => calling(
    (client) async => (await client.entries.createEntry(
      pb.CreateEntryRequest(
        entryId: entryId,
        sealedContent: sealedContent.value,
        sealedEntryKey: sealedEntryKey.value,
      ),
      options: client.unary(),
    )).entry,
  );

  @override
  Future<pb.Entry> write({
    required String entryId,
    required Bytes sealedContent,
    required int version,
    IList<pb.SealedEntryKey> entryKeys = const IListConst([]),
    IList<pb.SealedLinkKey> linkKeys = const IListConst([]),
  }) => calling(
    (client) async => (await client.entries.updateEntry(
      pb.UpdateEntryRequest(
        entryId: entryId,
        sealedContent: sealedContent.value,
        version: Int64(version),
        entryKeys: entryKeys.toList(),
        linkKeys: linkKeys.toList(),
      ),
      options: client.unary(),
    )).entry,
  );

  @override
  Future<void> erase(String entryId, {int keptVersion = 0}) => calling(
    (client) => client.entries.deleteEntry(
      pb.DeleteEntryRequest(
        entryId: entryId,
        keptVersion: keptVersion == 0 ? null : Int64(keptVersion),
      ),
      options: client.unary(),
    ),
  );

  @override
  Future<pb.LookupRecipientResponse> lookUp(String email) => calling(
    (client) => client.shares.lookupRecipient(
      pb.LookupRecipientRequest(email: email),
      options: client.unary(),
    ),
  );

  @override
  Future<pb.Entry> accept(String entryId) => calling(
    (client) async => (await client.shares.acceptInvitation(
      pb.AcceptInvitationRequest(entryId: entryId),
      options: client.reading(),
    )).entry,
  );

  @override
  Future<pb.ListSharesResponse> sharesOf(String entryId) => calling(
    (client) => client.shares.listShares(
      pb.ListSharesRequest(entryId: entryId),
      options: client.unary(),
    ),
  );

  @override
  Future<void> revoke({
    required String entryId,
    required String email,
    required int version,
    required Bytes sealedContent,
    required IList<pb.SealedEntryKey> entryKeys,
    required IList<pb.SealedLinkKey> linkKeys,
  }) => calling(
    (client) => client.shares.revokeShare(
      pb.RevokeShareRequest(
        entryId: entryId,
        email: email,
        version: Int64(version),
        sealedContent: sealedContent.value,
        entryKeys: entryKeys.toList(),
        linkKeys: linkKeys.toList(),
      ),
      options: client.unary(),
    ),
  );

  @override
  Future<void> drop(String entryId) => calling(
    (client) => client.shares.dropShare(
      pb.DropShareRequest(entryId: entryId),
      options: client.unary(),
    ),
  );

  @override
  Future<T> calling<T>(
    Future<T> Function(OwnSecretClient client) call, {
    bool settling = false,
  }) async {
    try {
      return await OwnSecretClient.retrying(
        () => call(latest()),
        worth: settling
            ? (error) => error.isTransportFailure
            : (error) => error.worthAnotherTry,
      );
    } on GrpcError catch (error) {
      throw VaultFailure.of(error);
    }
  }
}
