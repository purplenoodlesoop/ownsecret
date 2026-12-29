import "dart:async";

import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as contract;
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/harness.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

final class Again implements Prover {
  const Again(this._proof);

  final contract.CallProof _proof;

  @override
  Future<contract.CallProof> proofFor(
    Bytes serverName,
    String method,
    Bytes body,
  ) async => _proof;
}

void main() {
  final anotherServer = Bytes.of(const [5, 6, 7, 8]);
  final listingBody = Bytes.of(ListEntriesRequest().writeToBuffer());

  group("what a device proves a call with", () {
    test("is a key it holds, and nothing the server issued", () async {
      final (harness, ann) = await HarnessFlows.withAnn();
      final held = await ann.device.scope.until<Session, SessionSignedIn>(
        session,
      );
      final proof = await KeyProver.of(Harness.cipher, held.device).proofFor(
        harness.world.name.value,
        "/ownsecret.v1.Entries/ListEntries",
        listingBody,
      );
      expect(proof.signingKey, held.device.signingKey.value);
      final device = harness.world.accounts[ann.email]!.devices.values.single;
      expect(device.signingKey, held.device.signingKey.value);
    });

    test("is refused when the same proof is sent a second time", () async {
      final (harness, ann) = await HarnessFlows.withAnn();
      final held = await ann.device.scope.until<Session, SessionSignedIn>(
        session,
      );
      final proof = await KeyProver.of(Harness.cipher, held.device).proofFor(
        harness.world.name.value,
        "/ownsecret.v1.Entries/ListEntries",
        listingBody,
      );
      final client = OwnSecretClient(
        server: Harness.server,
        channel: harness.channel,
      ).provenBy(Again(proof));
      await client.entries.listEntries(
        ListEntriesRequest(),
        options: client.unary(),
      );
      await expectLater(
        client.entries.listEntries(
          ListEntriesRequest(),
          options: client.unary(),
        ),
        throwsA(
          isA<GrpcError>().having(
            (error) => error.code,
            "code",
            StatusCode.permissionDenied,
          ),
        ),
      );
    });

    test(
      "says its client is lost once the server has started afresh",
      () async {
        final (harness, ann) = await HarnessFlows.withAnn();
        final held = await ann.device.scope.until<Session, SessionSignedIn>(
          session,
        );
        final lost = Completer<void>();
        final client =
            OwnSecretClient(
              server: Harness.server,
              channel: harness.channel,
            ).provenBy(
              KeyProver.of(Harness.cipher, held.device),
              lost: lost.complete,
            );
        await client.entries.listEntries(
          ListEntriesRequest(),
          options: client.unary(),
        );
        harness.world.name.value = anotherServer;
        await expectLater(
          client.entries.listEntries(
            ListEntriesRequest(),
            options: client.unary(),
          ),
          throwsA(
            isA<GrpcError>().having(
              (error) => error.code,
              "code",
              StatusCode.aborted,
            ),
          ),
        );
        await lost.future.timeout(Harness.patience);
      },
    );

    test("is asked again once the server has started afresh", () async {
      final (harness, ann) = await HarnessFlows.withAnn();
      final scope = ann.device.scope;
      await scope.until<Session, SessionSignedIn>(session);
      await scope.read(vault)!.list();
      harness.world.name.value = anotherServer;
      await scope.read(vault)!.list();
    });

    test("is refused when the proof was made for another call", () async {
      final (harness, ann) = await HarnessFlows.withAnn();
      final held = await ann.device.scope.until<Session, SessionSignedIn>(
        session,
      );
      final proof = await KeyProver.of(Harness.cipher, held.device).proofFor(
        harness.world.name.value,
        "/ownsecret.v1.Devices/ListDevices",
        listingBody,
      );
      final client = OwnSecretClient(
        server: Harness.server,
        channel: harness.channel,
      ).provenBy(Again(proof));
      await expectLater(
        client.entries.listEntries(
          ListEntriesRequest(),
          options: client.unary(),
        ),
        throwsA(isA<GrpcError>()),
      );
    });
  });
}
