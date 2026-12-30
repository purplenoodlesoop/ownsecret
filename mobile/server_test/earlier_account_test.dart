import "dart:convert";
import "dart:io";

import "package:caffeine/caffeine.dart";
import "package:drift/drift.dart" show driftRuntimeOptions;
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/model/steady_channel.dart";
import "package:ownsecret/client/store/client.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/contacts/model/contacts_held.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/devices/model/cut_off.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart";
import "package:ownsecret/link/model/link_address.dart";
import "package:ownsecret/link/model/link_page.dart";
import "package:ownsecret/link/store/link_page.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/kept_sessions.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";
import "package:ownsecret/undo/model/undo.dart";
import "package:ownsecret/undo/store/open_version.dart";
import "package:ownsecret/unlock/model/platform_credential.dart";

import "../test/fake/device_store.dart";
import "../test/fake/dialler.dart";
import "../test/fake/enforcement.dart";
import "../test/fake/entries.dart";
import "../test/fake/exchange_steps.dart";
import "../test/fake/foregrounds.dart";
import "../test/fake/harness.dart";
import "../test/fake/losing_answers.dart";
import "../test/fake/signing_up.dart";
import "../test/fake/steps.dart";
import "../test/fake/transport.dart";
import "../test/support_move.dart";

final class ChannelFrom extends ClientChannelBase {
  ChannelFrom(this.address, this._next);

  final String address;

  final ClientChannelBase _next;

  @override
  ClientCall<Q, R> createCall<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
  ) => _next.createCall(
    method,
    requests,
    options.mergedWith(CallOptions(metadata: {"x-forwarded-for": address})),
  );

  @override
  Future<void> shutdown() => _next.shutdown();

  @override
  ClientConnection createConnection() => _next.createConnection();
}

final class Server {
  const Server();

  static final _port = int.parse(
    Platform.environment["OWNSECRET_TEST_PORT"] ??
        (throw StateError("These tests need a server: nix build .#checks")),
  );

  ClientChannelBase dialled({int from = 250}) => ChannelFrom(
    "192.0.2.$from",
    SteadyChannel(
      host: InternetAddress.loopbackIPv4.address,
      port: _port,
      foregrounds: TestForegrounds(),
      credentials: const ChannelCredentials.insecure(),
    ),
  );

  Device device(
    int seed, {
    DeviceStore? store,
    ClientChannelBase Function(ClientChannelBase channel)? over,
  }) => Device.wired(
    name: "Device $seed",
    seed: seed,
    store: store,
    cache: null,
    onScreen: false,
    asks: StoreAsking.never,
    channel: () => switch (dialled(from: seed)) {
      final channel => over?.call(channel) ?? channel,
    },
    credential: const NoPlatformCredential(),
    also: const {},
    elsewhere: const {},
    cipher: Harness.cipher,
    inFlight: InFlight(),
    resumes: TestForegrounds(),
  );

  Future<LinkPage> opened(LinkAddress address) async {
    final page = Scope(
      overrides: <StoreOverride>{
        linkAddress.overrideWith(Store<LinkAddress?>.accum((_) => address)),
        dialler.overrideWith(
          Store<Dialler>.accum((_) => FakeDialler(() => dialled(from: 251))),
        ),
      },
    );
    try {
      return await page.until<LinkPage, LinkPage>(
        linkPage,
        where: (shown) => shown is! LinkPageOpening,
      );
    } finally {
      page.dispose();
    }
  }

  Future<ListEntriesResponse> asTheEarlierApp(SessionSignedIn held) async {
    final client = OwnSecretClient(
      server: held.account.server,
      channel: dialled(),
    );
    try {
      final proven = client.provenBy(KeyProver.of(Harness.cipher, held.device));
      return await proven.entries.listEntries(
        ListEntriesRequest(),
        options: proven.unary(),
      );
    } finally {
      await client.close();
    }
  }
}

final class Earlier {
  const Earlier(this._held);

  factory Earlier.read() => Earlier(
    jsonDecode(
      File("server_test/recorded/earlier-accounts.json").readAsStringSync(),
    ) as Map<String, Object?>,
  );

  final Map<String, Object?> _held;

  LinkAddress get link => LinkAddress.of(Uri.parse(_held["link"]! as String))!;

  Map<String, Object?> _of(String name) => _held[name]! as Map<String, Object?>;

  String words(String name) => _of(name)["phrase"]! as String;

  RecoveryPhrase phrase(String name) =>
      (PhraseResult.parse(words(name)) as PhraseAccepted).phrase;

  Future<SessionSignedIn> session(String name, int device) async =>
      await const KeptSessions(Harness.cipher)
              .of((_of(name)["devices"]! as List<Object?>)[device])
          as SessionSignedIn;

  Future<DeviceStore> store(String name, int device) async {
    final store = MemoryDeviceStore();
    await store.keep(await session(name, device));
    return store;
  }
}

extension on Device {
  Future<void> untilNamed(Set<String> names) => untilListed(
    (held) => held.map((one) => one.content.name).toSet().containsAll(names),
  );

  Future<void> untilResealed(Set<String> names) => untilListed(
    (held) =>
        held.map((one) => one.content.name).toSet().containsAll(names) &&
        held.every((one) => one.sealedEntryKey.isPresent),
  );

  Bytes sealedKeyOf(String name) =>
      entriesHeld.firstWhere((one) => one.content.name == name).sealedEntryKey;

  String idOf(String name) =>
      entriesHeld.firstWhere((one) => one.content.name == name).entryId;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  const server = Server();
  const hers = {"Bank", "Wi-Fi", "Passport", "Shop"};

  test("an account that the earlier app and server made moves, with its "
      "devices, shares and links", () async {
    final earlier = Earlier.read();
    final phone = await earlier.session("ann", 1);
    expect((await server.asTheEarlierApp(phone)).entries.length, 4);

    final laptop = server.device(1, store: await earlier.store("ann", 0));
    final his = server.device(2, store: await earlier.store("bob", 0));
    await laptop.untilNamed(hers);
    await his.untilNamed({"Bank", "Shop", "Mail"});
    expect(laptop.invitations.single.name, "Mail");
    final before = {
      for (final one in laptop.entriesHeld) one.entryId: one.content,
    };

    await laptop.givesWords(earlier.words("ann"));
    await laptop.untilMoved();
    await laptop.untilResealed(hers);
    expect({
      for (final one in laptop.entriesHeld) one.entryId: one.content,
    }, before);
    expect(
      ((await server.opened(earlier.link)) as LinkPageOpened).content.name,
      "Bank",
    );
    expect(his.sealedKeyOf("Bank").isPresent, isFalse);

    await expectLater(
      server.asTheEarlierApp(phone),
      throwsA(
        isA<GrpcError>()
            .having((it) => it.code, "code", StatusCode.failedPrecondition)
            .having((it) => it.message, "message", contains("Update it")),
      ),
    );
    final late = server.device(3, store: await earlier.store("ann", 1));
    await late.untilMoved();
    await late.untilNamed(hers);
    expect(late.holding.material, laptop.holding.material);

    entrySaved(late.scope, (
      entryId: late.idOf("Bank"),
      content: "Bank".named("Password", "changed"),
    ));
    for (final device in [laptop, his]) {
      await device.untilListed(
        (held) => held.any(
          (one) => one.content == "Bank".named("Password", "changed"),
        ),
      );
    }

    await his.givesWords(earlier.words("bob"));
    await his.untilMoved();
    for (final device in [laptop, his]) {
      await device.untilListed(
        (held) => held.any(
          (one) => one.content.name == "Bank" && !one.entryKey.isFormer,
        ),
      );
    }
    await laptop.scope.until<ContactsHeld, ContactsRead>(
      contacts,
      where: (held) =>
          held.contacts.knownAs("bob@example.org")?.fingerprint != null,
    );

    inviteAsked(laptop.scope, (
      entryId: laptop.idOf("Wi-Fi"),
      email: "bob@example.org",
    ));
    await his.untilInvited((held) => held.any((one) => one.name == "Wi-Fi"));
    await laptop.scope.until<Invite, InviteIdle>(invite);
    invitationAccepted(his.scope, laptop.idOf("Wi-Fi"));
    await his.untilNamed({"Wi-Fi"});

    final fresh = server.device(4);
    await fresh.scope.recoveredWith(earlier.phrase("ann"));
    await fresh.untilNamed(hers);

    laptop.scope.cutOffWith(
      late.holding.account.deviceId,
      earlier.words("ann"),
    );
    await laptop.scope.until<CutOff, CutOffWorking>(cutOff);
    await laptop.scope.until<CutOff, CutOffNone>(cutOff);
    await late.scope.until<Session, SessionSignedOut>(session);
    await fresh.scope.until<Session, SessionSignedIn>(
      session,
      where: (held) => held.material == laptop.holding.material,
    );
    await fresh.untilNamed(hers);
    await his.untilNamed({"Bank", "Wi-Fi"});
  }, timeout: const Timeout(Duration(minutes: 4)));

  test("an account made now shares with digits, lets a device in and "
      "opens from a link", () async {
    final carl = server.device(11);
    await carl.scope.signUpWith("carl@example.org");
    final dora = server.device(12);
    await dora.scope.signUpWith("dora@example.org");
    final entryId = await carl.saved("Car".named("Code", "1234"), 71);
    inviteAsked(carl.scope, (entryId: entryId, email: "dora@example.org"));
    await dora.untilInvited((held) => held.length == 1);
    await dora.scope.until<ContactsHeld, ContactsRead>(
      contacts,
      where: (held) =>
          held.contacts.knownAs("carl@example.org")?.fingerprint != null,
    );
    invitationAccepted(dora.scope, entryId);
    await dora.untilNamed({"Car"});
    expect(dora.sealedKeyOf("Car").isPresent, isTrue);

    final second = server.device(13);
    await second.scope.joinAs(carl.scope, "carl@example.org");
    await second.untilNamed({"Car"});
    expect(second.holding.material, carl.holding.material);
    expect(second.sealedKeyOf("Car").isPresent, isTrue);
  }, timeout: const Timeout(Duration(minutes: 2)));

  test("an account whose answer never came is this device's own once the app "
      "is opened again", () async {
    final store = MemoryDeviceStore();
    final ended = server.device(
      31,
      store: store,
      over: (channel) => LosingAnswers(channel, "CreateAccount", after: 0),
    );
    final phrase = await ended.scope.wordsGiven("finn@example.org");
    await ended.scope.setBack(phrase);
    await ended.dispose();

    final opened = server.device(32, store: store);
    await opened.scope.signedIn();
    await server.device(33).scope.recoveredWith(phrase);
    await opened.saved("Mail".named(), 74);
  }, timeout: const Timeout(Duration(minutes: 1)));

  test("an earlier version and a deleted entry come back, also after a "
      "device was cut off", () async {
    final eve = server.device(21);
    final phrase = await eve.scope.signUpWith("eve@example.org");
    final other = server.device(22);
    await other.scope.joinAs(eve.scope, "eve@example.org");
    final before = "Car".named("Code", "1234");
    final after = "Car".named("Code", "5678");
    final car = await eve.saved(before, 72);
    final bike = await eve.saved("Bike".named("Lock", "4719"), 73);
    entrySaved(eve.scope, (entryId: car, content: after));
    await other.untilListed((held) => held.any((one) => one.content == after));
    entryDeleted(other.scope, bike);
    await eve.untilListed((held) => held.length == 1);

    eve.scope.cutOffWith(other.holding.account.deviceId, phrase.text);
    await eve.scope.until<CutOff, CutOffWorking>(cutOff);
    await eve.scope.until<CutOff, CutOffNone>(cutOff);
    await other.scope.until<Session, SessionSignedOut>(session);

    final kept = await eve.scope.read(vault)!.versions();
    expect(kept.versions.map((one) => (one.entryId, one.version.toInt())), {
      (car, 1),
      (bike, 1),
    });
    expect(
      await eve.scope.versionOpened(car, 1),
      isA<VersionOpened>().having((it) => it.content, "content", before),
    );
    entryRestored(eve.scope, bike);
    await eve.untilNamed({"Car", "Bike"});
    entrySaved(eve.scope, (entryId: car, content: before));
    await eve.untilListed((held) => held.any((one) => one.content == before));
  }, timeout: const Timeout(Duration(minutes: 2)));
}
