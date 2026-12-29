import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pbgrpc.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";

import "../world.dart";
import "cut_off.dart";

final class FakeDevices extends DevicesServiceBase {
  FakeDevices(this.world);

  final World world;

  @override
  Future<RequestJoinResponse> requestJoin(
    ServiceCall call,
    RequestJoinRequest request,
  ) async {
    await world.provenAs(
      call,
      "/ownsecret.v1.Devices/RequestJoin",
      request,
      request.device,
    );
    final account = world.byEmail(request.email);
    if (account == null) {
      throw const GrpcError.notFound("No account here has that address.");
    }
    final join = world.asked(account, request);
    return RequestJoinResponse(joinRequestId: join.id);
  }

  @override
  Stream<WatchJoinResponse> watchJoin(
    ServiceCall call,
    WatchJoinRequest request,
  ) async* {
    final (account, asked) = world.asking(
      request.joinRequestId,
      await world.provenBy(call, "/ownsecret.v1.Devices/WatchJoin", request),
    );
    final join = world.joinsWatched.add(asked.id)
        ? asked
        : account.joins[asked.id] = asked.watchedAgain();
    if (world.letIn[join.id] case final said? when !identical(join, asked)) {
      yield said;
      return;
    }
    yield WatchJoinResponse(
      event: .pending(JoinPending(accountOffer: await world.offered(join))),
    );
    yield* join.controller.stream;
  }

  @override
  Future<OfferJoinResponse> offerJoin(
    ServiceCall call,
    OfferJoinRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Devices/OfferJoin",
      request,
    );
    final join = world.waiting(account, request.joinRequestId);
    if (join.accountOffer == null) {
      await world.offer(account, join, request.accountOffer);
    }
    return OfferJoinResponse();
  }

  @override
  Future<RevealJoinResponse> revealJoin(
    ServiceCall call,
    RevealJoinRequest request,
  ) async {
    final (account, join) = world.asking(
      request.joinRequestId,
      await world.provenBy(call, "/ownsecret.v1.Devices/RevealJoin", request),
    );
    if (join.accountOffer == null) {
      throw const GrpcError.failedPrecondition(
        "No device of that account has taken the request up yet.",
      );
    }
    final opened = join.opened(
      world.standing.value?.opening ?? request.joinOpening,
      await world.answeredWith(join, request.joinAnswer),
    );
    account.joins[join.id] = opened;
    world.tell(
      account,
      WatchResponse(
        change: .joinWaiting(JoinWaiting(joinRequest: opened.asked)),
      ),
    );
    return RevealJoinResponse();
  }

  @override
  Future<CancelJoinResponse> cancelJoin(
    ServiceCall call,
    CancelJoinRequest request,
  ) async {
    final (account, join) = world.asking(
      request.joinRequestId,
      await world.provenBy(call, "/ownsecret.v1.Devices/CancelJoin", request),
    );
    world.endJoin(account, join, JoinOutcome.JOIN_OUTCOME_CANCELLED);
    return CancelJoinResponse();
  }

  @override
  Future<ApproveJoinResponse> approveJoin(
    ServiceCall call,
    ApproveJoinRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Devices/ApproveJoin",
      request,
    );
    world.approve(
      account,
      world.waiting(account, request.joinRequestId),
      request,
    );
    return ApproveJoinResponse();
  }

  @override
  Future<RefuseJoinResponse> refuseJoin(
    ServiceCall call,
    RefuseJoinRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Devices/RefuseJoin",
      request,
    );
    final join = account.joins[request.joinRequestId];
    if (join != null) {
      world.endJoin(account, join, JoinOutcome.JOIN_OUTCOME_REFUSED);
    }
    return RefuseJoinResponse();
  }

  @override
  Future<ListDevicesResponse> listDevices(
    ServiceCall call,
    ListDevicesRequest request,
  ) async {
    final (account, calling) = await world.anyCaller(
      call,
      "/ownsecret.v1.Devices/ListDevices",
      request,
    );
    return ListDevicesResponse(
      devices: account.devices.values.map((device) => device.told),
      currentDeviceId: calling.id,
    );
  }

  @override
  Future<StageCutOffResponse> stageCutOff(
    ServiceCall call,
    StageCutOffRequest request,
  ) async {
    if (world.former.value) {
      throw const GrpcError.unimplemented("No such call.");
    }
    final (_, calling) = await world.caller(
      call,
      "/ownsecret.v1.Devices/StageCutOff",
      request,
    );
    world.fits(request);
    if (request.cutOffId.isEmpty) {
      throw const GrpcError.invalidArgument("A cut-off has an id.");
    }
    world.staged
        .putIfAbsent("${calling.id} ${request.cutOffId}", () => {})
        .addAll({for (final one in request.entries) one.entryId: one});
    return StageCutOffResponse();
  }

  @override
  Future<CutOffDeviceResponse> cutOffDevice(
    ServiceCall call,
    CutOffDeviceRequest request,
  ) async {
    final (account, calling) = await world.caller(
      call,
      "/ownsecret.v1.Devices/CutOffDevice",
      request,
    );
    world.fits(request);
    await world.cutOff(account, calling, request);
    return CutOffDeviceResponse();
  }

  @override
  Future<RenewDeviceResponse> renewDevice(
    ServiceCall call,
    RenewDeviceRequest request,
  ) async {
    final (account, calling) = await world.anyCaller(
      call,
      "/ownsecret.v1.Devices/RenewDevice",
      request,
    );
    final stays = Bytes.of(calling.publicKey).isFormerKey && !account.hasMoved;
    account.devices[calling.id] = calling.changed(
      publicKey: stays ? null : request.sealingKey,
      renewedKey: stays ? request.sealingKey : const <int>[],
      vouch: request.vouch,
    );
    world.tellDevices(account);
    return RenewDeviceResponse();
  }

  @override
  Future<WelcomeDeviceResponse> welcomeDevice(
    ServiceCall call,
    WelcomeDeviceRequest request,
  ) async {
    final (account, _) = await world.caller(
      call,
      "/ownsecret.v1.Devices/WelcomeDevice",
      request,
    );
    final late = account.devices[request.keyMaterial.deviceId];
    if (late == null) {
      throw const GrpcError.notFound("No such device.");
    }
    if (late.sealedKeyMaterial.isEmpty) {
      account.devices[late.id] = late.changed(
        sealedKeyMaterial: request.keyMaterial.sealedKeyMaterial,
        vouch: request.keyMaterial.vouch,
      );
      world
        ..tell(
          account,
          WatchResponse(
            change: .keyMaterialWritten(
              KeyMaterialWritten(keyMaterial: [request.keyMaterial]),
            ),
          ),
        )
        ..tellDevices(account);
    }
    return WelcomeDeviceResponse();
  }

  @override
  Future<SignOutResponse> signOut(
    ServiceCall call,
    SignOutRequest request,
  ) async {
    final (account, calling) = await world.anyCaller(
      call,
      "/ownsecret.v1.Devices/SignOut",
      request,
    );
    world
      ..dropDevice(account, calling)
      ..tellDevices(account);
    return SignOutResponse();
  }
}
