import "dart:async";
import "dart:io";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart";
import "package:http2/transport.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/given_up.dart";
import "package:ownsecret/client/model/line.dart";
import "package:ownsecret/client/model/steady_channel.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/devices/model/devices.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/gen/ownsecret/v1/server.pbgrpc.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/model/sync.dart";
import "package:ownsecret/sync/store/watch.dart";

import "fake/foregrounds.dart";
import "fake/harness.dart";
import "fake/held.dart";
import "fake/holder_steps.dart";
import "fake/steps.dart";
import "fake/transport.dart";

final class NeverClosing extends ClientChannelBase {
  NeverClosing(this._next);

  final ClientChannelBase _next;

  @override
  ClientCall<Q, R> createCall<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
  ) => _next.createCall(method, requests, options);

  @override
  ClientConnection createConnection() =>
      throw StateError("Every call goes to the channel behind this one.");

  @override
  Future<void> shutdown() => Completer<void>().future;
}

final class Reached {
  const Reached(this.harness, this.road, this.phone);

  static Future<Reached> live() async {
    final harness = await Harness.start();
    final road = await harness.road();
    final resumes = TestForegrounds();
    final phone = harness.device(
      resumes: resumes,
      elsewhere: {Harness.server.text: () => road.channel(resumes)},
    );
    await phone.scope.signUpWith("ann@example.org");
    await phone.scope.until<Sync, SyncLive>(watching);
    await phone.scope.until<Devices, DevicesListed>(devices);
    return Reached(harness, road, phone);
  }

  final Harness harness;

  final Road road;

  final Device phone;

  FakeDevice get hers =>
      harness.world.byEmail("ann@example.org")!.devices.values.single;

  Future<void> settled() async {
    final before = harness.called.length;
    await Future<void>.delayed(const Duration(milliseconds: 150));
    if (harness.called.length != before) {
      await settled();
    }
  }

  Future<void> asked(void Function() act, String method) async {
    harness.called.clear();
    act();
    await Harness.waitUntil(
      () => harness.called.contains(method),
      "$method never reached the server",
      within: const Duration(seconds: 3),
    );
  }
}

void main() {
  test(
    "a connection that never closes keeps no other from being dialled",
    () async {
      final harness = await Harness.start();
      final phone = harness.device(
        elsewhere: {Harness.server.text: () => NeverClosing(harness.channel)},
      );
      await phone.scope.signUpWith("ann@example.org");
      for (final _ in Iterable<int>.generate(2)) {
        final before = phone.scope.read(connection)!.dialled;
        serverRedialled(phone.scope, before);
        await phone.scope.until<Connection?, Connection>(
          connection,
          where: (held) => !identical(held.dialled, before),
        );
      }
      await harness.stop();
    },
  );

  group("a connection that dies without a word", () {
    test("costs a call moments, though a list was under way on it", () async {
      final at = await Reached.live();
      final waits = Completer<void>();
      at.harness.faults.slow["ListEntries"] = waits.future;
      entriesReread(at.phone.scope);
      await Harness.waitUntil(
        () => at.harness.faults.slow.isEmpty,
        "the list was never asked for",
      );
      for (final _ in Iterable<int>.generate(3)) {
        at.road.swallow();
        await at.asked(() => devicesRead(at.phone.scope), "ListDevices");
      }
      waits.complete();
      await at.phone.scope.until<Reach, ReachReachable>(reach);
      await at.harness.stop();
    });

    test("is found out with nobody asking for anything", () async {
      final at = await Reached.live();
      await at.asked(at.road.swallow, "Watch");
      await at.phone.scope.until<Sync, SyncLive>(watching);
      await at.harness.stop();
    });
  });

  test("another network is dialled over at once, and the account is followed "
      "there alone", () async {
    final at = await Reached.live();
    final dialled = at.road.dialled;
    await at.asked(at.phone.network.change, "Watch");
    expect(at.road.dialled, dialled + 1);
    await Harness.waitUntil(
      () => at.hers.watchers.length == 1,
      "the stream over the network before went on",
    );
    await at.harness.stop();
  });

  test("a call left on a line that is closing is not left there when the line "
      "dies", () async {
    final at = await Reached.live();
    await at.settled();
    final never = Completer<void>();
    at.harness.faults.slow["ListVersions"] = never.future;
    at.phone.scope.read(vault)!.versions().ignore();
    await Harness.waitUntil(
      () => at.harness.faults.slow.isEmpty,
      "the versions were never asked for",
    );
    await at.asked(at.phone.network.change, "Watch");
    await Future<void>.delayed(Road.waits.answer * 2);
    await at.asked(at.road.swallow, "ListVersions");
    never.complete();
    await at.harness.stop();
  });

  test("a line that is asked in any moment of its closing fails nothing "
      "later", () async {
    final far = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    far.listen(ServerTransportConnection.viaSocket);
    for (var moment = 0; moment < 10; moment += 1) {
      final line = Line(
        await Socket.connect(far.address, far.port),
        TestForegrounds(),
        Road.waits,
      );
      await line.probe();
      final closed = line.transport.finish();
      for (var turn = 0; turn < moment; turn += 1) {
        await Future<void>.value();
      }
      await line.probe();
      await closed;
      line.cut();
    }
    await far.close();
  });

  test("a phone put away follows nothing and sends nothing, and is back at "
      "once", () async {
    final at = await Reached.live();
    await at.settled();
    at.phone.resumes.leave();
    await Harness.waitUntil(
      () => at.hers.watchers.isEmpty,
      "the stream went on behind",
    );
    await Future<void>.delayed(const Duration(milliseconds: 100));
    final carried = at.road.carried;
    final dialled = at.road.dialled;
    await Future<void>.delayed(Road.waits.lull * 4);
    expect(at.road.carried, carried);
    expect(at.road.dialled, dialled);
    await at.asked(at.phone.resumes.resume, "Watch");
    await at.phone.scope.until<Sync, SyncLive>(watching);
    expect(at.road.dialled, dialled + 1);
    await at.harness.stop();
  });

  test("a stream given up before it was sent is never opened", () async {
    final harness = await Harness.start();
    final ann = await harness.holderOn("ann@example.org");
    await ann.device.scope.until<Sync, SyncLive>(watching);
    final hers = harness.world.byEmail(ann.email)!.devices.values.single;
    final held = ann.device.scope.read(connection)!;
    final named = Completer<void>();
    harness.faults.slow["ServerName"] = named.future;
    final fresh = OwnSecretClient(
      server: Harness.server,
      channel: SharedChannel(harness.channel),
    ).provenBy(held.prover);
    for (final _ in Iterable<int>.generate(8)) {
      final given = fresh.sync
          .watch(WatchRequest(), options: fresh.stream())
          .endingWithItsListener
          .listen((_) {}, onError: (Object _) {});
      await pumpEventQueue();
      await given.cancel();
    }
    named.complete();
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(hers.watchers, hasLength(1));
    await harness.stop();
  });

  group("a handshake that hangs", () {
    test("is given up, and the next call dials again", () async {
      final mute = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
      final dialled = <Socket>[];
      mute.listen(dialled.add);
      final channel = SteadyChannel(
        host: "127.0.0.1",
        port: mute.port,
        foregrounds: TestForegrounds(),
        waits: Road.waits,
      );
      final names = ServerClient(channel);
      for (final times in [1, 2]) {
        await expectLater(
          names.serverName(ServerNameRequest()),
          throwsA(
            isA<GrpcError>().having(
              (error) => error.code,
              "code",
              StatusCode.unavailable,
            ),
          ),
        );
        expect(dialled, hasLength(times));
      }
      await mute.close();
    });

    test("holds up no call for which another dial would do", () async {
      final harness = await Harness.start();
      final road = await harness.road();
      final held = <Completer<Socket>>[];
      final dialling =
          Dialling(() {
              final one = Completer<Socket>();
              held.add(one);
              return one.future;
            }, Road.waits)
            ..urge()
            ..urge();
      expect(held, hasLength(1));
      await Future<void>.delayed(Road.waits.settling);
      dialling.urge();
      expect(held, hasLength(2));
      final reached = await Socket.connect("127.0.0.1", road.port);
      held.last.complete(reached);
      expect(await dialling.first, same(reached));
      held.first.completeError(const SocketException("Too late."));
      reached.destroy();
      await road.close();
    });
  });
}
