import "dart:async";
import "dart:convert";

import "package:caffeine/caffeine.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/address/model/availability.dart";
import "package:ownsecret/address/model/pair.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/classified.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/given_up.dart";
import "package:ownsecret/client/model/new_device.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/call.dart";
import "package:ownsecret/devices/model/account_rotation.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as contract;
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/sync/model/sync.dart";

part "joining_admission.dart";

final joinStepped = Event<JoinStep>();

final joining = Store<Joining>.accum((ctx) {
  ctx
      .on(joinStepped)
      .restart(
        (step) => switch (step) {
          JoinAsked(:final pair) => ctx._ask(pair),
          JoinGaveUp() => ctx._giveUp(),
        },
      );
  return const Joining.idle();
});

extension on StoreAcc<Joining> {
  static const _olderApp =
      "The device that answered runs an older version of OwnSecret. Update it, "
      "and ask again.";

  Stream<Edit<Joining>> _ask(AddressPair pair) async* {
    yield (_) => const Joining.asking();
    final keys = read(cipher);
    final device = await keys.mintDeviceSecrets();
    final name = await read(deviceNames).read();
    final opening = keys.mintOpening();
    final commitment = await keys.joinCommitmentOf(opening);
    final said = device.announcedAs(name);
    try {
      if (!await answered(pair.server, (client) => client.takesPresentKeys())) {
        yield* _back(AccountRotation.serverTooOld);
        return;
      }
      final held = await answered(
        pair.server,
        (client) => client.accounts.checkAddress(
          CheckAddressRequest(email: pair.email.text),
          options: client.unary(),
        ),
      );
      final refusal =
          held.availability.joinRefusal ??
          await read(deviceStore).refusal(pair.email.text);
      if (refusal != null) {
        yield* _back(refusal);
        return;
      }
      final asked = await answered(
        pair.server,
        (client) => client.devices.requestJoin(
          RequestJoinRequest(
            idempotencyKey: device._joinKey,
            email: pair.email.text,
            device: said,
            joinCommitment: commitment.value,
          ),
          options: client.unary(),
        ),
        provenBy: KeyProver.of(keys, device),
      );
      final waiting = JoiningWaiting(
        joinRequestId: asked.joinRequestId,
        server: pair.server,
        email: pair.email,
        device: device,
        opening: opening,
        offering: keys.joinOfferingOf(said, commitment),
      );
      yield (_) => waiting;
      entranceOpened(this, const Entrance.joining());
      yield* _watch(
        pair,
        waiting,
        until: DateTime.now().add(Joining.lasts),
        wait: OwnSecretClient.firstBackoff,
      );
    } on CallFailure catch (failure) {
      yield* _back(failure.reason);
    } on Object catch (error) {
      yield* _back(CallFailure.unforeseen(error));
    }
  }

  Stream<Edit<Joining>> _watch(
    AddressPair pair,
    JoiningWaiting waiting, {
    required DateTime until,
    required Duration wait,
  }) async* {
    final answers = StreamIterator(
      streamingFrom(
        pair.server,
        KeyProver.of(read(cipher), waiting.device),
        (client) => client.devices
            .watchJoin(
              WatchJoinRequest(joinRequestId: waiting.joinRequestId),
              options: client.stream(),
            )
            .endingWithItsListener,
      ),
    );
    try {
      yield* _following(pair, waiting, answers, until: until, wait: wait);
    } finally {
      await answers.cancel();
    }
  }

  Future<({WatchJoinResponse? answer, GrpcError lost})> _heard(
    StreamIterator<WatchJoinResponse> answers,
  ) async {
    try {
      return (
        answer: await answers.moveNext() ? answers.current : null,
        lost: const GrpcError.unavailable(CallFailure.unreachableReason),
      );
    } on GrpcError catch (error) {
      return (answer: null, lost: error);
    } on Object catch (error) {
      return (
        answer: null,
        lost: GrpcError.internal(CallFailure.unforeseen(error)),
      );
    }
  }

  Stream<Edit<Joining>> _following(
    AddressPair pair,
    JoiningWaiting waiting,
    StreamIterator<WatchJoinResponse> answers, {
    required DateTime until,
    required Duration wait,
  }) async* {
    final (:answer, :lost) = await _heard(answers);
    if (answer == null) {
      if (!lost.worthAnotherTry || !DateTime.now().isBefore(until)) {
        yield* _back(lost._lostReason);
        return;
      }
      await answers.cancel();
      await Future<void>.delayed(wait);
      if (waiting.reached != null) {
        await _reveal(pair, waiting);
      }
      yield* _watch(pair, waiting, until: until, wait: Sync.longer(wait));
      return;
    }
    final Bytes offer;
    switch (answer.event) {
      case WatchJoinResponseEventApproved(:final approved):
        yield* _letIn(pair, waiting, approved);
        return;
      case WatchJoinResponseEventEnded(:final ended):
        yield* _back(ended.outcome._why);
        return;
      case WatchJoinResponseEventPending(:final pending):
        offer = Bytes.of(pending.accountOffer);
      case WatchJoinResponseEventNotSet():
        offer = Bytes.of(const []);
    }
    if (waiting.reached != null || offer.length == 0) {
      yield* _following(pair, waiting, answers, until: until, wait: wait);
      return;
    }
    final reached = await read(cipher).askingSideOf(
      offering: waiting.offering,
      accountOffer: offer,
      opening: waiting.opening,
    );
    if (reached == null) {
      await _forget(pair.server, waiting.joinRequestId, waiting.device);
      yield* _back(_olderApp);
      return;
    }
    final shown = waiting.reaching(reached);
    yield (_) => shown;
    await _reveal(pair, shown);
    yield* _following(pair, shown, answers, until: until, wait: wait);
  }

  Future<void> _reveal(AddressPair pair, JoiningWaiting waiting) async {
    try {
      await answered(
        pair.server,
        (client) => client.devices.revealJoin(
          RevealJoinRequest(
            joinRequestId: waiting.joinRequestId,
            joinOpening: waiting.opening.value,
            joinAnswer: waiting.reached?.answer.value,
          ),
          options: client.unary(),
        ),
        provenBy: KeyProver.of(read(cipher), waiting.device),
      );
    } on CallFailure catch (_) {
      return;
    }
  }
}
