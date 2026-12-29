import "package:caffeine/caffeine.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/address/store/served_from.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/classified.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/client.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/server.pb.dart";
import "package:ownsecret/server/model/moving.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

final movingServerTyped = Event<String>();

final movingLinksTyped = Event<String>();

final movingSubmitted = Event<void>();

final moving = Store<Moving>.accum((ctx) {
  ctx.on(movingServerTyped).set((text) => ctx.current.withServer(text));
  ctx.on(movingLinksTyped).set((text) => ctx.current.withLinks(text));
  ctx.on(movingSubmitted).drop((_) => ctx._move());
  final held = ctx.read(session);
  return held is SessionSignedIn
      ? Moving.typing(
          server: held.account.server.text,
          links: held.account.links?.text ?? "",
        )
      : const Moving.typing(server: "", links: "");
});

extension on StoreAcc<Moving> {
  Stream<Edit<Moving>> _move() async* {
    final held = read(session);
    final asked = current;
    if (held is! SessionSignedIn || asked is! MovingTyping) {
      return;
    }
    final links = asked.links.trim();
    switch ((
      ServerAddressResult.parse(asked.server),
      links.isEmpty ? null : ServerAddressResult.parse(links),
    )) {
      case (ServerAddressRefused(:final problem), _) ||
          (_, ServerAddressRefused(:final problem)):
        yield (now) => now.refusedWith(problem.refusal);
      case (
        ServerAddressAccepted(address: final server),
        final ServerAddressAccepted? opened,
      ):
        yield (_) => Moving.working(server: asked.server, links: asked.links);
        final refusal = await _refusal(held, server, opened?.address);
        if (refusal != null) {
          yield (now) => now.refusedWith(refusal);
          return;
        }
        final now = read(session);
        if (now is SessionSignedIn) {
          sessionKept(
            this,
            now.copyWith(
              account: now.account.copyWith(
                server: server,
                links: opened?.address,
              ),
            ),
          );
        }
        yield (now) => now.done;
    }
  }

  Future<String?> _refusal(
    SessionSignedIn held,
    ServerAddress server,
    ServerAddress? links,
  ) async {
    try {
      if (!server.reaches(held.account.server) &&
          await _deviceAt(server, held) != held.account.deviceId) {
        return Moving.doesNotKnow;
      }
      return links == null ||
              links.reaches(server) ||
              read(servedFrom).isNotEmpty ||
              await _nameAt(links) == await _nameAt(server)
          ? null
          : Moving.linksElsewhere;
    } on GrpcError catch (error) {
      return error.isUnanswered
          ? Moving.nothingAnswers
          : error.isRejection || error.isRefusal
          ? Moving.doesNotKnow
          : error.message ?? Moving.doesNotKnow;
    } on Object catch (error) {
      return CallFailure.unforeseen(error);
    }
  }

  Future<String> _deviceAt(ServerAddress server, SessionSignedIn held) =>
      _at(server, (client) async {
        final proven = client.provenBy(KeyProver.of(read(cipher), held.device));
        return (await proven.devices.listDevices(
          ListDevicesRequest(),
          options: proven.unary(),
        )).currentDeviceId;
      });

  Future<Bytes> _nameAt(ServerAddress server) => _at(
    server,
    (client) async => Bytes.of(
      (await client.names.serverName(
        ServerNameRequest(),
        options: client.unary(),
      )).name,
    ),
  );

  Future<T> _at<T>(
    ServerAddress server,
    Future<T> Function(OwnSecretClient client) ask,
  ) async {
    final client = read(dialler).dial(server);
    try {
      return await OwnSecretClient.retrying(() => ask(client));
    } finally {
      await client.close();
    }
  }
}
