import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/store/joining.dart";
import "package:ownsecret/signin/store/sign_in.dart";

import "fake/harness.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

void main() {
  group("following a join request", () {
    test("proves nothing by the request's own identity", () async {
      final (harness, _) = await HarnessFlows.withAnn();
      final asking = harness.device(name: "Second device", seed: 2);
      signInServerTyped(asking.scope, Harness.server.text);
      signInEmailTyped(asking.scope, "ann@example.org");
      signInJoinAsked(asking.scope);
      final waiting = await asking.scope.until<Joining, JoiningWaiting>(
        joining,
      );
      final stranger = await Harness.cipher.mintDeviceSecrets();
      final client = OwnSecretClient(
        server: Harness.server,
        channel: harness.channel,
      ).provenBy(KeyProver.of(Harness.cipher, stranger));
      await expectLater(
        client.devices.cancelJoin(
          CancelJoinRequest(joinRequestId: waiting.joinRequestId),
          options: client.unary(),
        ),
        throwsA(isA<GrpcError>()),
      );
      final asked = OwnSecretClient(
        server: Harness.server,
        channel: harness.channel,
      ).provenBy(KeyProver.of(Harness.cipher, waiting.device));
      await asked.devices.cancelJoin(
        CancelJoinRequest(joinRequestId: waiting.joinRequestId),
        options: asked.unary(),
      );
      await asking.dispose();
    });
  });
}
