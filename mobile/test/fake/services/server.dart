import "package:grpc/grpc.dart";
import "package:ownsecret/gen/ownsecret/v1/server.pbgrpc.dart";

import "../world.dart";

final class FakeServer extends ServerServiceBase {
  FakeServer(this.world);

  final World world;

  @override
  Future<ServerNameResponse> serverName(
    ServiceCall call,
    ServerNameRequest request,
  ) async => ServerNameResponse(
    name: world.name.value.value,
    form: world.former.value ? null : 2,
    keptDays: world.keepsVersions ? World.daysKept : null,
  );
}
