import "dart:async";

import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";

import "held.dart";
import "world.dart";

extension WorldJoins on World {
  FakeJoin asked(FakeAccount account, RequestJoinRequest request) {
    final standing = this.standing.value;
    final join = FakeJoin(
      id: mint("join"),
      device: standing == null
          ? request.device
          : (request.device.deepCopy()..publicKey = standing.askingKey),
      commitment: standing == null
          ? request.joinCommitment
          : standing.commitment,
    );
    account.joins[join.id] = join;
    tell(
      account,
      WatchResponse(change: .joinWaiting(JoinWaiting(joinRequest: join.asked))),
    );
    return join;
  }

  (FakeAccount, FakeJoin) asking(String joinRequestId, Bytes proven) {
    final held = byJoin(joinRequestId);
    return held != null && Bytes.of(held.$2.device.signingKey) == proven
        ? held
        : throw const GrpcError.notFound("No such request.");
  }

  FakeJoin waiting(FakeAccount account, String joinRequestId) {
    final join = account.joins[joinRequestId];
    return join == null || join.over
        ? throw const GrpcError.notFound("No such request.")
        : join;
  }

  Future<List<int>> offered(FakeJoin join) async {
    final theirs = join.accountOffer;
    final standing = this.standing.value;
    if (theirs == null) {
      return const <int>[];
    }
    return standing == null ? theirs : standing.insteadOfOffer(theirs);
  }

  Future<List<int>> answeredWith(FakeJoin join, List<int> answer) async {
    final standing = this.standing.value;
    final offer = join.accountOffer;
    return standing == null || offer == null
        ? answer
        : standing.insteadOfAnswer(offer);
  }

  Future<void> offer(
    FakeAccount account,
    FakeJoin join,
    List<int> accountOffer,
  ) async {
    final taken = join.offered(accountOffer);
    account.joins[join.id] = taken;
    taken.controller.add(
      WatchJoinResponse(
        event: .pending(JoinPending(accountOffer: await offered(taken))),
      ),
    );
  }

  void approve(FakeAccount account, FakeJoin join, ApproveJoinRequest request) {
    account.joins[join.id] = join.ended();
    final device = joined(
      account,
      join.device,
      sealedKeyMaterial: request.sealedKeyMaterial,
      vouch: request.vouch,
    );
    final said = letIn[join.id] = WatchJoinResponse(
      event: .approved(
        JoinApproved(
          accountId: account.id,
          deviceId: device.id,
          sealedKeyMaterial:
              insteadOfSealedMaterial.value ?? request.sealedKeyMaterial,
        ),
      ),
    );
    join.controller.add(said);
    unawaited(join.close());
    this
      ..tell(
        account,
        WatchResponse(change: .joinOver(JoinOver(joinRequestId: join.id))),
      )
      ..tellDevices(account);
  }
}
