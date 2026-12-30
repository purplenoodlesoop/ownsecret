import "dart:io";

import "package:caffeine/caffeine.dart";
import "package:drift/drift.dart" show driftRuntimeOptions;
import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart";
import "package:http2/transport.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/entries/store/entry_cache.dart";
import "package:ownsecret/fill/model/filler.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/unlock/model/platform_credential.dart";

import "device.dart";
import "edge.dart";
import "enforcement.dart";
import "foregrounds.dart";
import "road.dart";
import "services/accounts.dart";
import "services/devices.dart";
import "services/entries.dart";
import "services/links.dart";
import "services/server.dart";
import "services/shares.dart";
import "services/sync.dart";
import "transport.dart";
import "world.dart";

export "device.dart";
export "edge.dart";
export "road.dart";
export "world.dart";

final class Harness {
  Harness._(
    this.world,
    this.called,
    this._server,
    this._channel,
    this._inFlight,
    this.faults,
  );

  static const server = ServerAddress(text: "https://vault.example.org");

  static const patience = Duration(seconds: 10);

  static const glance = Duration(milliseconds: 5);

  static const cipher = Cipher(LatticeLibrary());

  static Future<Harness> start({List<String>? permitted, Bytes? name}) async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    final world = World(
      cipher: Harness.cipher,
      permitted: permitted,
      name: name,
    );
    final called = <String>[];
    final inFlight = InFlight();
    final faults = Faults();
    final server = ConnectionServer(
      [
        FakeAccounts(world),
        FakeDevices(world),
        FakeServer(world),
        FakeEntries(world),
        FakeShares(world),
        FakeLinks(world),
        FakeSync(world),
      ],
      [
        (_, method) {
          called.add(method.name);
          return null;
        },
      ],
      [inFlight, faults],
    );
    return Harness._(
      world,
      called,
      server,
      InProcessChannel(server),
      inFlight,
      faults,
    );
  }

  static Future<void> waitUntil(
    bool Function() ready,
    String never, {
    Duration within = patience,
  }) async {
    final deadline = DateTime.now().add(within);
    while (DateTime.now().isBefore(deadline)) {
      if (ready()) {
        return;
      }
      await Future<void>.delayed(glance);
    }
    throw StateError(never);
  }

  final World world;

  final List<String> called;

  final Faults faults;

  final ConnectionServer _server;
  final ClientChannelBase _channel;

  final InFlight _inFlight;

  Device device({
    String name = "A device",
    int seed = 1,
    DeviceStore? store,
    EntryCache? cache,
    bool reachable = true,
    bool onScreen = false,
    StoreAsking asks = StoreAsking.never,
    ClientChannelBase? over,
    PlatformCredential credential = const NoPlatformCredential(),
    Filler filler = const NoFiller(),
    Set<StoreOverride> also = const {},
    Map<String, ClientChannelBase Function()> elsewhere = const {},
    TestForegrounds? resumes,
  }) => Device.wired(
    name: name,
    seed: seed,
    store: store,
    cache: cache,
    onScreen: onScreen,
    asks: asks,
    channel: over == null
        ? reachable
              ? () => SharedChannel(_channel)
              : UnreachableChannel.new
        : () => over,
    credential: credential,
    also: also,
    elsewhere: elsewhere,
    resumes: resumes ?? TestForegrounds(),
    cipher: Harness.cipher,
    inFlight: _inFlight,
    filler: filler,
  );

  Future<Road> road() async {
    final listening = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    listening.listen(
      (socket) => _server.serveConnection(
        connection: ServerTransportConnection.viaSocket(socket),
      ),
    );
    return Road.to(listening);
  }

  ClientChannelBase get channel => _channel;

  ClientChannelBase lineOfItsOwn() => InProcessChannel(_server);

  Future<Edge> edge() => Edge.before(_server);

  bool answers(String service) => _server.lookupService(service) != null;

  Future<void> stop() async {
    world.hangUp();
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}
