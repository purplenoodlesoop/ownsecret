import "package:caffeine/caffeine.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/classified.dart";
import "package:ownsecret/server/model/moving.dart";
import "package:ownsecret/server/store/asking.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

final movingServerTyped = Event<String>();

final movingSubmitted = Event<void>();

final moving = Store<Moving>.accum((ctx) {
  ctx.on(movingServerTyped).set((text) => ctx.current.withServer(text));
  ctx.on(movingSubmitted).drop((_) => ctx._move());
  final held = ctx.read(session);
  return held is SessionSignedIn
      ? Moving.typing(server: held.account.server.text)
      : const Moving.typing(server: "");
});

extension on StoreAcc<Moving> {
  Stream<Edit<Moving>> _move() async* {
    final held = read(session);
    final asked = current;
    if (held is! SessionSignedIn || asked is! MovingTyping) {
      return;
    }
    switch (ServerAddressResult.parse(asked.server)) {
      case ServerAddressRefused(:final problem):
        yield (now) => now.refusedWith(problem.refusal);
      case ServerAddressAccepted(address: final server):
        yield (_) => Moving.working(server: asked.server);
        final refusal = await _refusal(held, server);
        if (refusal != null) {
          yield (now) => now.refusedWith(refusal);
          return;
        }
        final now = read(session);
        if (now is SessionSignedIn && !server.reaches(now.account.server)) {
          sessionKept(
            this,
            now.copyWith(account: now.account.settledAt(server)),
          );
        }
        yield (now) => now.done;
    }
  }

  Future<String?> _refusal(SessionSignedIn held, ServerAddress server) async {
    try {
      return server.reaches(held.account.server) ||
              await deviceAt(server, held) == held.account.deviceId
          ? null
          : Moving.doesNotKnow;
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
}
