import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:grpc/grpc_connection_interface.dart";
import "package:ownsecret/app/foregrounds.dart";
import "package:ownsecret/app/network.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/app/store/network.dart" as networks;
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/store/cipher.dart" as ciphers;
import "package:ownsecret/client/store/client.dart";
import "package:ownsecret/entries/model/image_taker.dart";
import "package:ownsecret/entries/store/entry_cache.dart";
import "package:ownsecret/entries/store/entry_place_device.dart";
import "package:ownsecret/entries/store/images.dart";
import "package:ownsecret/fill/model/filler.dart";
import "package:ownsecret/fill/store/filling.dart" as fillers;
import "package:ownsecret/phrase/store/phrase.dart";
import "package:ownsecret/session/model/device_names.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/store_enforcement.dart";
import "package:ownsecret/session/store/enforcement.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/transfer/model/target.dart";
import "package:ownsecret/transfer/store/transfer.dart";
import "package:ownsecret/unlock/model/frames.dart";
import "package:ownsecret/unlock/model/platform_credential.dart";
import "package:ownsecret/unlock/store/credential.dart";
import "package:ownsecret/unlock/store/frames.dart";

import "device_store.dart";
import "dialler.dart";
import "enforcement.dart";
import "foregrounds.dart";
import "harness.dart";
import "images.dart";
import "network.dart";
import "transfer.dart";
import "transport.dart";
import "waking.dart";

final class Device {
  const Device({
    required this.scope,
    required this.store,
    required this.cache,
    required this.exports,
    required this.imports,
    required this.images,
    required this.resumes,
    required this.network,
    required this.inFlight,
  });

  final Scope scope;

  final DeviceStore store;

  final EntryCache cache;

  final MemoryExportTarget exports;

  final MemoryImportSource imports;

  final HeldImageTaker images;

  final TestForegrounds resumes;

  final TestNetwork network;

  final InFlight inFlight;

  Future<void> dispose() async {
    await Harness.waitUntil(
      () => inFlight.quiet,
      "a call to the server never finished",
    );
    await Future<void>.delayed(const Duration(milliseconds: 20));
    scope.dispose();
  }

  factory Device.wired({
    required String name,
    required int seed,
    required DeviceStore? store,
    required EntryCache? cache,
    required bool onScreen,
    required StoreAsking asks,
    required ClientChannelBase Function() channel,
    required PlatformCredential credential,
    required Set<StoreOverride> also,
    required Map<String, ClientChannelBase Function()> elsewhere,
    required Cipher cipher,
    required InFlight inFlight,
    required TestForegrounds resumes,
    Filler filler = const NoFiller(),
  }) {
    final kept = store ?? MemoryDeviceStore();
    final held = cache ?? KeptEntryCache(const EntryPlace().inMemory());
    final exports = MemoryExportTarget();
    final imports = MemoryImportSource();
    final images = HeldImageTaker();
    final network = TestNetwork();
    final scope = Scope(
      overrides: {
        ...also,
        dialler.overrideWith(
          Store<Dialler>.accum((_) => FakeDialler(channel, elsewhere)),
        ),
        deviceStore.overrideWith(Store<DeviceStore>.accum((_) => kept)),
        deviceNames.overrideWith(
          Store<DeviceNames>.accum((_) => FixedDeviceNames(name)),
        ),
        randomness.overrideWith(Store<Random>.accum((_) => Random(seed))),
        platformCredential.overrideWith(
          Store<PlatformCredential>.accum((_) => credential),
        ),
        storeEnforcement.overrideWith(
          Store<StoreEnforcement>.accum((_) => asks.enforcement),
        ),
        frames.overrideWith(Store<Frames>.accum((_) => const DrawnFrames())),
        ciphers.cipher.overrideWith(Store<Cipher>.accum((_) => cipher)),
        entryCache.overrideWith(Store<EntryCache>.accum((_) => held)),
        exportTarget.overrideWith(Store<ExportTarget>.accum((_) => exports)),
        importSource.overrideWith(Store<ImportSource>.accum((_) => imports)),
        imageTaker.overrideWith(Store<ImageTaker>.accum((_) => images)),
        fillers.filler.overrideWith(Store<Filler>.accum((_) => filler)),
        foregrounds.overrideWith(Store<Foregrounds>.accum((_) => resumes)),
        networks.network.overrideWith(Store<Network>.accum((_) => network)),
      },
    );
    if (!onScreen) {
      scope.wake();
    }
    return Device(
      scope: scope,
      store: kept,
      cache: held,
      exports: exports,
      imports: imports,
      images: images,
      resumes: resumes,
      network: network,
      inFlight: inFlight,
    );
  }
}
