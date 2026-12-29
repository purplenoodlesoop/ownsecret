import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/join_reached.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/call.dart";
import "package:ownsecret/devices/model/approvals.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/store/watch.dart";

final joinAnswered = Event<JoinAnswer>();

final approvals = Store<Approvals>.accum((ctx) {
  ctx.on(syncChanged).queue((change) async* {
    if (change.change case WatchResponseChangeJoinWaiting(:final joinWaiting)) {
      yield* ctx._waiting(joinWaiting.joinRequest);
    }
    if (change.change case WatchResponseChangeJoinOver(:final joinOver)) {
      yield (now) => now.without(joinOver.joinRequestId);
    }
  });
  ctx.on(session).parallel((held) async* {
    if (held is! SessionSignedIn) {
      yield (_) => const Approvals();
    }
  });
  ctx.on(joinAnswered).queue((answer) => ctx._answer(answer));
  return const Approvals();
});

extension on StoreAcc<Approvals> {
  Stream<Edit<Approvals>> _waiting(JoinRequest request) async* {
    if (read(session) case final SessionSignedIn held) {
      final keys = read(cipher);
      final reached = await keys.accountSideOf(held.material.seed, request);
      if (reached == null) {
        await _takeUp(held, request);
        return;
      }
      yield (now) =>
          now.withWaiting(Asking(request: request, code: reached.code));
    }
  }

  Future<void> _takeUp(SessionSignedIn held, JoinRequest request) async {
    try {
      final offer = await read(cipher)
          .accountOfferOf(held.material.seed, request);
      await answered(
        held.account.server,
        (client) => client.devices.offerJoin(
          OfferJoinRequest(
            joinRequestId: request.joinRequestId,
            accountOffer: offer.value,
          ),
          options: client.unary(),
        ),
        provenBy: KeyProver.of(read(cipher), held.device),
      );
    } on CallFailure catch (_) {
      return;
    }
  }

  Stream<Edit<Approvals>> _answer(JoinAnswer answer) async* {
    if (read(session) case final SessionSignedIn held) {
      try {
        switch (answer) {
          case JoinApproval(:final request):
            final reached = await read(cipher)
                .accountSideOf(held.material.seed, request);
            if (reached != null) {
              await _approve(held, request, reached);
            }
          case JoinRefusal(:final request):
            await answered(
              held.account.server,
              (client) => client.devices.refuseJoin(
                RefuseJoinRequest(joinRequestId: request.joinRequestId),
                options: client.unary(),
              ),
              provenBy: KeyProver.of(read(cipher), held.device),
            );
        }
        yield (now) => now.without(answer.request.joinRequestId);
      } on UnsealableKey catch (_) {
        yield (now) => now.refusedWith(UnsealableKey.reason);
      } on CallFailure catch (failure) {
        yield (now) => now.refusedWith(failure.reason);
      } on Object catch (error) {
        yield (now) => now.refusedWith(CallFailure.unforeseen(error));
      }
    }
  }

  Future<void> _approve(
    SessionSignedIn held,
    JoinRequest request,
    JoinReached reached,
  ) async {
    final keys = read(cipher);
    final sealingKey = Bytes.of(request.device.publicKey);
    final sealed = await keys.sealAcrossJoin(
      sealingKey: sealingKey,
      reached: reached,
      secret: held.material.encoded,
    );
    final vouch = await keys.vouchOf(
      held.material.seed,
      signingKey: Bytes.of(request.device.signingKey),
      sealingKey: sealingKey,
    );
    await answered(
      held.account.server,
      (client) => client.devices.approveJoin(
        ApproveJoinRequest(
          joinRequestId: request.joinRequestId,
          sealedKeyMaterial: sealed.value,
          vouch: vouch.value,
        ),
        options: client.unary(),
      ),
      provenBy: KeyProver.of(keys, held.device),
    );
  }
}
