import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:fixnum/fixnum.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/link.pb.dart" as pb;

mixin GrpcVaultLinks implements Vault {
  Future<T> calling<T>(
    Future<T> Function(OwnSecretClient client) call, {
    bool settling = false,
  });

  @override
  Future<pb.Link> makeLink({
    required String linkId,
    required String entryId,
    required Bytes sealedEntryKey,
    required Bytes sealedSecret,
  }) => calling(
    (client) async => (await client.links.makeLink(
      pb.MakeLinkRequest(
        linkId: linkId,
        entryId: entryId,
        sealedEntryKey: sealedEntryKey.value,
        sealedSecret: sealedSecret.value,
      ),
      options: client.unary(),
    )).link,
  );

  @override
  Future<void> revokeLink({
    required String entryId,
    required String linkId,
    required int version,
    required Bytes sealedContent,
    required IList<pb.SealedEntryKey> entryKeys,
    required IList<pb.SealedLinkKey> linkKeys,
  }) => calling(
    (client) => client.links.revokeLink(
      pb.RevokeLinkRequest(
        entryId: entryId,
        linkId: linkId,
        version: Int64(version),
        sealedContent: sealedContent.value,
        entryKeys: entryKeys.toList(),
        linkKeys: linkKeys.toList(),
      ),
      options: client.unary(),
    ),
  );
}
