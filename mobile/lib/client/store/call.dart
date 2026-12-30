import "package:caffeine/caffeine.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/classified.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/client.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/server.pb.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

extension Talking on StateSource {
  Future<T> talkingTo<T>(
    ServerAddress server,
    Prover? provenBy,
    Future<T> Function(OwnSecretClient client) call,
  ) async {
    final held = read(connection);
    if (held != null && held.serves(server, provenBy)) {
      return call(held.client);
    }
    final fresh = read(dialler).dial(server);
    try {
      return await call(provenBy == null ? fresh : fresh.provenBy(provenBy));
    } finally {
      fresh.cut().ignore();
    }
  }

  Stream<T> streamingFrom<T>(
    ServerAddress server,
    Prover? provenBy,
    Stream<T> Function(OwnSecretClient client) open,
  ) async* {
    final held = read(connection);
    if (held != null && held.serves(server, provenBy)) {
      yield* open(held.client);
      return;
    }
    final fresh = read(dialler).dial(server);
    try {
      yield* open(provenBy == null ? fresh : fresh.provenBy(provenBy));
    } finally {
      fresh.cut().ignore();
    }
  }
}

extension Removal on StateSource {
  Future<bool> isRemoved(ServerAddress server, Prover provenBy) async {
    try {
      await talkingTo(server, provenBy, (client) async {
        await client.names.serverName(
          ServerNameRequest(),
          options: client.unary(),
        );
        await client.devices.stageCutOff(
          StageCutOffRequest(),
          options: client.unary(),
        );
      });
      return false;
    } on GrpcError catch (error) {
      return error.isRejection;
    } on Object catch (_) {
      return false;
    }
  }
}

extension Answering on StoreAcc<Object?> {
  Future<T> answered<T>(
    ServerAddress server,
    Future<T> Function(OwnSecretClient client) call, {
    Prover? provenBy,
  }) async {
    try {
      final value = await OwnSecretClient.retrying(
        () => talkingTo(server, provenBy, call),
      );
      reachObserved(this, const Reach.reachable());
      return value;
    } on GrpcError catch (error) {
      if (error.isUnanswered) {
        reachObserved(
          this,
          const Reach.unreachable(CallFailure.unreachableReason),
        );
        throw const CallFailure.unreachable(CallFailure.unreachableReason);
      }
      if (error.isRejection && provenBy != null && _isOwn(provenBy)) {
        if (!await isRemoved(server, provenBy)) {
          reachObserved(this, error.reached);
          throw const CallFailure.refused(CallFailure.unrecognisedReason);
        }
        sessionWiped(this);
      }
      reachObserved(this, const Reach.reachable());
      throw CallFailure.refused(_said(error), isLasting: error.isLasting);
    }
  }

  bool _isOwn(Prover provenBy) => switch (read(session)) {
    SessionSignedIn(:final device) =>
      provenBy == KeyProver.of(read(cipher), device),
    SessionUnread() || SessionSignedOut() => false,
  };

  static String _said(GrpcError error) {
    final message = error.message;
    return message == null || message.isEmpty
        ? CallFailure.refusedReason
        : message;
  }
}
