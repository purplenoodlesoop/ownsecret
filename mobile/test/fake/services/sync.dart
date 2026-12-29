import "dart:async";

import "package:grpc/grpc.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pbgrpc.dart";

import "../world.dart";

final class FakeSync extends SyncServiceBase {
  FakeSync(this.world);

  final World world;

  @override
  Stream<WatchResponse> watch(ServiceCall call, WatchRequest request) async* {
    world.watchAsked();
    if (world.closed.value) {
      throw const GrpcError.unavailable("This server is away.");
    }
    final (account, device) = await world.caller(
      call,
      "/ownsecret.v1.Sync/Watch",
      request,
    );
    final changes = StreamController<WatchResponse>();
    device.watchers.add(changes);
    try {
      yield WatchResponse(change: .heartbeat(Heartbeat()));
      for (final join in account.joins.values.where((one) => !one.over)) {
        yield WatchResponse(
          change: .joinWaiting(JoinWaiting(joinRequest: join.asked)),
        );
      }
      yield* changes.stream;
    } finally {
      device.watchers.remove(changes);
    }
  }
}
