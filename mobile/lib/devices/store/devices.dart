import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/call.dart";
import "package:ownsecret/devices/model/devices.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/store/watch.dart";

final devicesRead = Event<void>();

final devices = Store<Devices>.accum((ctx) {
  ctx.on(devicesRead).restart((_) => ctx._read());
  ctx.on(syncChanged).run((change) {
    if (change.change is WatchResponseChangeDevicesWritten) {
      devicesRead(ctx);
    }
  });
  ctx.on(session).restart((held) async* {
    if (held is SessionSignedIn) {
      yield* ctx._read();
    } else {
      yield (_) => const Devices.unread();
    }
  });
  if (ctx.read(session) is SessionSignedIn) {
    devicesRead(ctx);
  }
  return const Devices.unread();
});

extension DeviceListing on StoreAcc<Object?> {
  Future<ListDevicesResponse> listedDevices(SessionSignedIn held) => answered(
    held.account.server,
    (client) => client.devices.listDevices(
      ListDevicesRequest(),
      options: client.unary(),
    ),
    provenBy: KeyProver.of(read(cipher), held.device),
  );
}

extension on StoreAcc<Devices> {
  Stream<Edit<Devices>> _read() async* {
    if (read(session) case final SessionSignedIn held) {
      yield (now) => now is DevicesListed ? now : const Devices.unread();
      try {
        final answer = await listedDevices(held);
        yield (_) => Devices.listed(
          devices: answer.devices.toIList(),
          currentDeviceId: answer.currentDeviceId,
        );
      } on CallFailure catch (failure) {
        yield (_) => Devices.failed(failure.reason);
      } on Object catch (error) {
        yield (_) => Devices.failed(CallFailure.unforeseen(error));
      }
    }
  }
}
