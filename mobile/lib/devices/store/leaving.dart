import "package:caffeine/caffeine.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/call.dart";
import "package:ownsecret/devices/model/leaving.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

final signedOut = Event<void>();

final accountDeleted = Event<void>();

final leaving = Store<Leaving>.accum((ctx) {
  ctx
      .on(signedOut)
      .drop(
        (_) => ctx._leave(
          (client, options) =>
              client.devices.signOut(SignOutRequest(), options: options),
        ),
      );
  ctx
      .on(accountDeleted)
      .drop(
        (_) => ctx._leave(
          (client, options) => client.accounts.deleteAccount(
            DeleteAccountRequest(),
            options: options,
          ),
        ),
      );
  return const Leaving.here();
});

extension on StoreAcc<Leaving> {
  Stream<Edit<Leaving>> _leave(
    Future<Object?> Function(OwnSecretClient client, CallOptions options) tell,
  ) async* {
    if (read(session) case final SessionSignedIn held) {
      yield (_) => const Leaving.going();
      try {
        await answered(
          held.account.server,
          (client) => tell(client, client.unary()),
          provenBy: KeyProver.of(read(cipher), held.device),
        );
        sessionWiped(this);
        yield (_) => const Leaving.here();
      } on CallFailure catch (failure) {
        yield (_) => Leaving.failed(failure.reason);
      } on Object catch (error) {
        yield (_) => Leaving.failed(CallFailure.unforeseen(error));
      }
    }
  }
}
