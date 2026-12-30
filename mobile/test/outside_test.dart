import "dart:async";

import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/given_up.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/gen/ownsecret/v1/server.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/sync/model/sync.dart";
import "package:ownsecret/sync/store/watch.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/steps.dart";

final class Abroad {
  const Abroad(this.harness, this.edge);

  static Future<Abroad> start() async {
    final harness = await Harness.start();
    return Abroad(harness, await harness.edge());
  }

  final Harness harness;

  final Edge edge;

  Device device(int seed) => harness.device(
    seed: seed,
    elsewhere: {Harness.server.text: () => edge.channel},
  );

  int get followed => harness.world
      .byEmail("ann@example.org")!
      .devices
      .values
      .single
      .watchers
      .length;

  Future<void> followedAnew(Device phone) async {
    final asked = harness.world.watchesAsked;
    await Harness.waitUntil(
      () => harness.world.watchesAsked > asked && followed == 1,
      "the account was never followed over the new way",
    );
    await phone.scope.until<Sync, SyncLive>(watching);
  }

  Future<ServerNameResponse> named(ClientChannelBase channel) async {
    final client = OwnSecretClient(server: Harness.server, channel: channel);
    try {
      return await client.names.serverName(
        ServerNameRequest(),
        options: client.unary(),
      );
    } finally {
      await client.close();
    }
  }

  Future<void> stop() async {
    await harness.stop();
    await edge.close();
  }
}

void main() {
  test("where gRPC is refused, the server is reached all the same", () async {
    final at = await Abroad.start();
    at.edge.moveOutside();
    await expectLater(
      at.named(at.edge.nativeChannel),
      throwsA(
        isA<GrpcError>().having(
          (error) => error.code,
          "code",
          StatusCode.permissionDenied,
        ),
      ),
    );
    expect(
      (await at.named(at.edge.channel)).name,
      at.harness.world.name.value.value,
    );
    await at.stop();
  });

  test("what the server refuses is told as it is", () async {
    final at = await Abroad.start();
    at.edge.moveOutside();
    final client = OwnSecretClient(
      server: Harness.server,
      channel: at.edge.channel,
    );
    await expectLater(
      client.sync.watch(WatchRequest(), options: client.stream()).first,
      throwsA(
        isA<GrpcError>().having(
          (error) => error.message,
          "message",
          World.notProven.message,
        ),
      ),
    );
    await client.close();
    await at.stop();
  });

  test("a stream given up outside ends at the server", () async {
    final at = await Abroad.start();
    at.edge.moveOutside();
    final phone = at.device(1);
    await phone.scope.signUpWith("ann@example.org");
    await phone.scope.until<Sync, SyncLive>(watching);
    final client = phone.scope.read(connection)!.client;
    final another = client.sync.watch(WatchRequest(), options: client.stream());
    await another.first;
    await Harness.waitUntil(() => at.followed == 2, "no other stream came");
    await another.cancel();
    await Harness.waitUntil(() => at.followed == 1, "the other stream went on");
    await at.stop();
  });

  test(
    "a stream given up before it was sent is never opened outside",
    () async {
      final at = await Abroad.start();
      at.edge.moveOutside();
      final phone = at.device(1);
      await phone.scope.signUpWith("ann@example.org");
      await phone.scope.until<Sync, SyncLive>(watching);
      final named = Completer<void>();
      at.harness.faults.slow["ServerName"] = named.future;
      final fresh = OwnSecretClient(
        server: Harness.server,
        channel: at.edge.channel,
      ).provenBy(phone.scope.read(connection)!.prover);
      for (final _ in Iterable<int>.generate(8)) {
        final given = fresh.sync
            .watch(WatchRequest(), options: fresh.stream())
            .endingWithItsListener
            .listen((_) {}, onError: (Object _) {});
        await Future<void>.delayed(const Duration(milliseconds: 5));
        await given.cancel();
      }
      final asked = at.harness.world.watchesAsked;
      named.complete();
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(at.harness.world.watchesAsked, asked);
      expect(at.followed, 1);
      await fresh.close();
      await at.stop();
    },
  );

  test("a phone goes out and comes home, and follows its account by one "
      "stream", () async {
    final at = await Abroad.start();
    final phone = at.device(1);
    await phone.scope.signUpWith("ann@example.org");
    await phone.scope.until<Sync, SyncLive>(watching);
    for (final move in [at.edge.moveOutside, at.edge.moveInside]) {
      final followed = at.followedAnew(phone);
      move();
      await followed;
      final large = "a" * 3000000;
      final id = await phone.saved(
        "mail".named("note", large),
        at.harness.world.watchesAsked,
      );
      expect(phone.entriesHeld.any((entry) => entry.entryId == id), isTrue);
    }
    await at.stop();
  });
}
