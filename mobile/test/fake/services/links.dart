import "package:grpc/grpc.dart";
import "package:ownsecret/gen/ownsecret/v1/link.pbgrpc.dart";

import "../held.dart";
import "../world.dart";

final class FakeLinks extends LinksServiceBase {
  FakeLinks(this.world);

  final World world;

  static const opensNothing = GrpcError.notFound("That link opens nothing.");

  @override
  Future<MakeLinkResponse> makeLink(
    ServiceCall call,
    MakeLinkRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Links/MakeLink",
      request,
    );
    final held = (account.email, request.entryId);
    world.owns(held);
    world.links[request.linkId] ??= FakeLink(
      owned: held,
      sealedEntryKey: request.sealedEntryKey,
      sealedSecret: request.sealedSecret,
      madeAt: world.now,
    );
    world.tellShares(held);
    return MakeLinkResponse(
      link: world
          .linksOf(held)
          .firstWhere((link) => link.linkId == request.linkId),
    );
  }

  @override
  Future<RevokeLinkResponse> revokeLink(
    ServiceCall call,
    RevokeLinkRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Links/RevokeLink",
      request,
    );
    final held = (account.email, request.entryId);
    world.owns(held);
    if (world.links[request.linkId]?.owned != held) {
      throw const GrpcError.notFound("That entry has no such link.");
    }
    world
      ..writable(
        held,
        version: request.version,
        sealedContent: request.sealedContent,
        keys: request.entryKeys,
      )
      ..links.remove(request.linkId)
      ..revise(held, request.sealedContent, request.version)
      ..resealKeys(held, request.entryKeys)
      ..resealLinks(held, request.linkKeys)
      ..tellEntry(held)
      ..tellShares(held);
    return RevokeLinkResponse();
  }

  @override
  Future<OpenLinkResponse> openLink(
    ServiceCall call,
    OpenLinkRequest request,
  ) async {
    world.opened.add(request.linkId);
    final link = world.links[request.linkId];
    final entry = link == null ? null : world.entries[link.owned];
    if (link == null || entry == null) {
      throw opensNothing;
    }
    return OpenLinkResponse(
      entryId: link.owned.$2,
      ownerAccountId: world.byEmail(link.owned.$1)?.id ?? "",
      version: world.asOwned(link.owned, entry).version,
      sealedContent: entry.sealedContent,
      sealedEntryKey: link.sealedEntryKey,
    );
  }
}
