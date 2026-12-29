import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/address/store/served_from.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/server/model/moving.dart";
import "package:ownsecret/server/store/moving.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/linking.dart";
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

  Future<Moving> asked(Device device, String server, [String links = ""]) {
    device.scope.read(moving);
    movingServerTyped(device.scope, server);
    movingLinksTyped(device.scope, links);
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

  test("links open at the address given for them", () async {
    final (harness, device, _) = await signedIn();
    final entryId = await device.saved("Mail".named(), 3);
    await device.linked(entryId);
    final before = harness.world.linksOf(("ann@example.org", entryId)).single;
    expect((await asked(device, Harness.server.text, public)).error, isNull);
    await device.scope.until<Session, SessionSignedIn>(
      session,
      where: (held) => held.account.links != null,
    );
    expect(
      (await device.copiedAgain(before))!.text,
      startsWith("$public/#link/"),
    );
    expect(device.signedIn.account.server, Harness.server);
  });

  for (final (what, server, links, said) in const [
    ("where nothing answers", nowhere, "", Moving.nothingAnswers),
    ("of another server", stranger, "", Moving.doesNotKnow),
    ("for links that leads elsewhere", moved, stranger, Moving.linksElsewhere),
  ]) {
    test("an address $what changes nothing", () async {
      final (_, device, _) = await signedIn();
      final refused = await asked(device, server, links);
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
}
