import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/entries/model/opening.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/link.pb.dart" as pb;
import "package:ownsecret/link/model/link_address.dart";

typedef MintedLink = ({
  String linkId,
  Bytes secret,
  Bytes sealedSecret,
  Bytes sealedEntryKey,
});

extension LinkSealing on Cipher {
  Future<MintedLink> mintedLink({
    required String linkId,
    required String entryId,
    required KeyMaterial material,
    required EntryKey entryKey,
  }) async {
    final secret = mintKey();
    return (
      linkId: linkId,
      secret: secret,
      sealedSecret: await keepOwn(material, secret, Purpose.linkSecret(linkId)),
      sealedEntryKey: await _sealedToLink(material, secret, entryKey, entryId),
    );
  }

  Future<Bytes?> linkSecretOf(KeyMaterial material, pb.Link link) async {
    final opened = await openOwn(
      material,
      Bytes.of(link.sealedSecret),
      Purpose.linkSecret(link.linkId),
    );
    return opened?.length == Cipher.keyLength ? opened : null;
  }

  Future<IList<pb.SealedLinkKey>> linkKeysFor({
    required KeyMaterial standing,
    required KeyMaterial material,
    required String entryId,
    required Iterable<pb.Link> links,
    required EntryKey entryKey,
  }) async => IList(
    (await Future.wait(
      links.map((link) async {
        final secret = await linkSecretOf(standing, link);
        return secret == null
            ? null
            : pb.SealedLinkKey(
                linkId: link.linkId,
                sealedEntryKey: (await _sealedToLink(
                  material,
                  secret,
                  entryKey,
                  entryId,
                )).value,
              );
      }),
    )).nonNulls,
  );

  Future<IList<pb.Link>> linksResealed({
    required KeyMaterial standing,
    required KeyMaterial minted,
    required Iterable<pb.Link> links,
  }) async => IList(
    await Future.wait(
      links.map((link) async {
        final secret = await linkSecretOf(standing, link);
        return pb.Link(
          linkId: link.linkId,
          madeAtMillis: link.madeAtMillis,
          sealedSecret: secret == null
              ? null
              : (await keepOwn(
                  minted,
                  secret,
                  Purpose.linkSecret(link.linkId),
                )).value,
        );
      }),
    ),
  );

  Future<EntryContent?> openedLink(
    LinkAddress address,
    pb.OpenLinkResponse opened,
  ) async {
    final sealed = Bytes.of(opened.sealedEntryKey);
    final entryKey = await openEntryKey(
      address.secret,
      sealed,
      opened.entryId,
      formerly: sealed.length == _formerLength,
    );
    return entryKey == null
        ? null
        : contentOf(
            entryKey,
            pb.Entry(
              entryId: opened.entryId,
              sealedContent: opened.sealedContent,
              version: opened.version,
              ownerAccountId: opened.ownerAccountId,
            ),
          );
  }

  static final _formerLength =
      KeyLength.former + Cipher.wrappedLength(Cipher.keyLength);

  Future<Bytes> _sealedToLink(
    KeyMaterial material,
    Bytes secret,
    EntryKey entryKey,
    String entryId,
  ) async => sealEntryKey(
    material.isFormer ? await formerKeyOf(secret) : await sealingKeyOf(secret),
    entryKey,
    entryId,
  );
}
