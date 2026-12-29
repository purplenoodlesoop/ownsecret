import "package:caffeine/caffeine.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/store/client.dart";
import "package:ownsecret/gen/ownsecret/v1/link.pb.dart" as pb;
import "package:ownsecret/link/model/link_address.dart";
import "package:ownsecret/link/model/link_page.dart";
import "package:ownsecret/link/model/link_sealing.dart";

final linkPageAsked = Event<void>();

final linkAddress = Store<LinkAddress?>.accum((_) => null);

final linkPage = Store<LinkPage>.accum((ctx) {
  ctx.on(linkPageAsked).restart((_) async* {
    final address = ctx.read(linkAddress);
    if (address == null) {
      yield (_) => const LinkPage.nothing();
      return;
    }
    yield (_) => const LinkPage.opening();
    final client = ctx.read(dialler).dial(address.server);
    try {
      final opened = await OwnSecretClient.retrying(
        () => client.links.openLink(
          pb.OpenLinkRequest(linkId: address.linkId),
          options: client.reading(),
        ),
      );
      final content = await ctx.read(cipher).openedLink(address, opened);
      yield (_) =>
          content == null ? const LinkPage.nothing() : LinkPage.opened(content);
    } on GrpcError catch (error) {
      yield (_) => LinkPage.of(error);
    } on Object catch (error) {
      yield (_) => LinkPage.failed(CallFailure.unforeseen(error));
    } finally {
      await client.close();
    }
  });

  linkPageAsked(ctx);
  return const LinkPage.opening();
});
