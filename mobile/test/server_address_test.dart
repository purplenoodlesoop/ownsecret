import "dart:convert";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/address/store/served_from.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/link/model/link_page.dart";
import "package:ownsecret/server/model/moving.dart";
import "package:ownsecret/server/store/moving.dart";
import "package:ownsecret/server/store/settling.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/linking.dart";
import "fake/screens.dart";
import "fake/signed_in.dart";
import "fake/steps.dart";
import "fake/transport.dart";
import "support_flows_harness.dart";

void main() {
  const old = "https://old.example.org";
  const moved = "https://new.example.org";
  const public = "https://links.example.org";
  const nowhere = "https://nowhere.example.org";
  const stranger = "https://stranger.example.org";

  Future<Moving> asked(Device device, String server) {
    device.scope.read(moving);
    movingServerTyped(device.scope, server);
    return device.scope.after<Moving, MovingTyping>(
      moving,
      () => movingSubmitted(device.scope),
      where: (held) => held.moved || held.error != null,
    );
  }

  Future<(Harness, Device, SwitchedChannel)> signedIn() async {
    final harness = await HarnessFlows.started();
    final another = await Harness.start(name: Bytes.of(const [7]));
    addTearDown(another.stop);
    final dying = SwitchedChannel(harness.channel)..up();
    final device = harness.device(
      elsewhere: {
        Harness.server.text: () => SharedChannel(dying),
        old: () => SharedChannel(dying),
        moved: () => SharedChannel(harness.channel),
        public: () => SharedChannel(harness.channel),
        nowhere: UnreachableChannel.new,
        stranger: () => SharedChannel(another.channel),
      },
    );
    await device.scope.signUpWith("ann@example.org");
    await device.scope.until<Reach, ReachReachable>(reach);
    return (harness, device, dying);
  }

  test("a server that moved is followed to its new address, by the calls, the "
      "live stream, the links and what is kept", () async {
    final (harness, device, dying) = await signedIn();
    final entryId = await device.saved("Mail".named(), 3);
    dying.down();
    harness.world.endWatches();
    await device.scope.until<Reach, ReachUnreachable>(reach);

    expect((await asked(device, moved)).error, isNull);
    await device.scope.until<Reach, ReachReachable>(reach);
    expect(device.scope.read(connection)!.account.server.text, moved);
    await device.saved("Bank".named(), 4);
    expect(device.scope.read(entries).held.length, 2);
    expect((await device.linked(entryId)).text, startsWith("$moved/#link/"));
    final kept = await device.store.read();
    expect(
      ((kept as KeptRead).held as SessionSignedIn).account.server,
      const ServerAddress(text: moved),
    );
  });

  for (final (what, server, said) in const [
    ("where nothing answers", nowhere, Moving.nothingAnswers),
    ("of another server", stranger, Moving.doesNotKnow),
  ]) {
    test("an address $what changes nothing", () async {
      final (_, device, _) = await signedIn();
      final refused = await asked(device, server);
      expect(refused.error, said);
      expect(device.signedIn.account.server, Harness.server);
      expect(device.scope.read(session), isA<SessionSignedIn>());
    });
  }

  test("a page follows the server it was opened from", () async {
    final (harness, device, _) = await signedIn();
    final page = harness.device(
      store: device.store,
      elsewhere: {moved: () => SharedChannel(harness.channel)},
      also: {servedFrom.overrideWith(Store<String>.accum((_) => moved))},
    );
    await page.scope.until<Reach, ReachReachable>(reach);
    expect(page.signedIn.account.server, const ServerAddress(text: moved));
  });

  group("an address for links from an earlier version", () {
    Future<(Harness, Device, SwitchedChannel)> updated(
      String? links, {
      bool isUp = true,
    }) async {
      final (harness, before, _) = await signedIn();
      final entryId = await before.saved("Mail".named(), 3);
      await before.linked(entryId);
      final held = before.signedIn;
      final written = {
        ...jsonDecode(jsonEncode(held.account)) as Map<String, Object?>,
        if (links != null) "links": {"text": links},
      };
      await before.store.keep(
        held.copyWith(account: Account.fromJson(written)),
      );
      await before.dispose();
      final another = await Harness.start(name: Bytes.of(const [7]));
      addTearDown(another.stop);
      final line = SwitchedChannel(harness.channel);
      if (isUp) {
        line.up();
      }
      final device = harness.device(
        store: before.store,
        elsewhere: {
          public: () => SharedChannel(line),
          stranger: () => SharedChannel(another.channel),
        },
      );
      await device.scope.until<Reach, ReachReachable>(reach);
      await device.untilListed((listed) => listed.length == 1);
      return (harness, device, line);
    }

    Future<Account> kept(Device device) async =>
        ((await device.store.read() as KeptRead).held as SessionSignedIn)
            .account;

    Future<void> expectSettled(Harness harness, Device device) async {
      const now = ServerAddress(text: public);
      expect(
        await device.scope.until<ServerAddress?, ServerAddress>(settled),
        now,
      );
      await device.scope.until<Session, SessionSignedIn>(
        session,
        where: (held) => held.account.server == now,
      );
      expect((await kept(device)).server, now);
      expect((await kept(device)).unsettled, isNull);
      expect(device.scope.read(connection)?.account.server, now);
      final entryId = await device.saved("Bank".named(), 4);
      expect((await device.linked(entryId)).text, startsWith("$public/#link/"));
    }

    Future<void> expectAsItWas(Device device, String links) async {
      await Future<void>.delayed(Screens.callLadder);
      expect(device.scope.read(settled), isNull);
      expect(device.signedIn.account.server, Harness.server);
      expect((await kept(device)).unsettled?.text, links);
      final entryId = device.entriesHeld.single.entryId;
      expect((await device.linked(entryId)).text, startsWith("$links/#link/"));
    }

    test("that was never given leaves the server's own", () async {
      final (_, device, _) = await updated(null);
      expect(device.scope.read(settled), isNull);
      expect(device.signedIn.account.server, Harness.server);
      final entryId = device.entriesHeld.single.entryId;
      expect(
        (await device.linked(entryId)).text,
        startsWith("${Harness.server.text}/#link/"),
      );
    });

    test("becomes the server's once it is proven, and links made before go on "
        "opening", () async {
      final (harness, device, _) = await updated(public);
      final link = harness.world.linksOf((
        "ann@example.org",
        device.entriesHeld.single.entryId,
      )).single;
      await expectSettled(harness, device);
      final again = (await device.copiedAgain(link))!;
      expect(again.text, startsWith("$public/#link/"));
      expect(await harness.opened(again), isA<LinkPageOpened>());
      settledForgotten(device.scope);
      await pumpEventQueue();
      expect(device.scope.read(settled), isNull);
    });

    test("that does not answer now is asked again later", () async {
      final (harness, device, line) = await updated(public, isUp: false);
      await expectAsItWas(device, public);
      line.up();
      device.resumes.resume();
      await expectSettled(harness, device);
    });

    test("that leads elsewhere changes nothing", () async {
      final (_, device, _) = await updated(stranger);
      await expectAsItWas(device, stranger);
    });

    test("that is the server's already is let go of unsaid", () async {
      final (_, device, _) = await updated(Harness.server.text);
      await device.scope.until<Session, SessionSignedIn>(
        session,
        where: (held) => held.account.unsettled == null,
      );
      expect(device.scope.read(settled), isNull);
      expect((await kept(device)).server, Harness.server);
    });
  });
}
