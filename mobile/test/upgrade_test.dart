import "dart:io";

import "package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/store/entry_cache.dart";
import "package:ownsecret/entries/store/entry_place_device.dart";
import "package:ownsecret/entries/widget/entries_screen.dart";
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart" as pb;
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/secure_device_store.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/model/store_enforcement.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/kept.dart";
import "fake/screens.dart";
import "fake/steps.dart";

extension on Device {
  Future<Directory> keptByPreviousBuild() async {
    final held = (await cache.read())!;
    final directory = await Directory.systemTemp.createTemp("kept");
    await File("${directory.path}/${SealedFile.name}").writeAsBytes(
      pb.ListEntriesResponse(
        entries: held.entries,
        invitations: held.invitations,
      ).writeToBuffer(),
    );
    return directory;
  }
}

void main() {
  testWidgets(
    "a device updated from the previous build lists what it kept, offline",
    (tester) async {
      final (harness, directory, updated) = (await tester.runAsync(() async {
        final harness = await Harness.start();
        final ann = await harness.holderOn("ann@example.org");
        await ann.device.saved("Mail".named("Username", "ann"), 3);
        final directory = await ann.device.keptByPreviousBuild();
        final platform = FakeKeptStore();
        FlutterSecureStoragePlatform.instance = platform;
        final store = SecureDeviceStore(
          cipher: Harness.cipher,
          enforcement: const FixedStoreEnforcement(
            does: false,
            everyRead: false,
          ),
        );
        if (await ann.device.store.read() case KeptRead(
          held: final SessionSignedIn kept,
        )) {
          await store.keep(kept);
        }
        expect(platform.keys, isNotEmpty);
        final updated = harness.device(
          store: store,
          cache: KeptEntryCache(
            const EntryPlace().kept(directory: () async => directory),
          ),
          reachable: false,
        );
        await updated.scope.until<Reach, ReachUnreachable>(reach);
        await updated.scope.until<Session, SessionSignedIn>(session);
        return (harness, directory, updated);
      }))!;
      await tester.pumpWidget(updated.showing(const EntriesScreen()));
      await tester.settleUntil(() => "Mail".drawn);
      expect("Mail".drawn, isTrue);
      await tester.runAsync(() async {
        expect(
          File("${directory.path}/${SealedFile.name}").existsSync(),
          isFalse,
        );
        await harness.stop();
        await updated.cache.close();
        await directory.delete(recursive: true);
      });
    },
  );
}
