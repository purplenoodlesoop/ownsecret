import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/steps.dart";
import "fake/transport.dart";

void main() {
  test("a server redialled is dialled afresh for the next call", () async {
    final harness = await Harness.start();
    final ann = await harness.holderOn("ann@example.org");
    final scope = ann.device.scope;
    final first = scope.read(connection)!.dialled;
    serverRedialled(scope, first);
    final next = await scope.until<Connection?, Connection>(
      connection,
      where: (held) => !identical(held.dialled, first),
    );
    serverRedialled(scope, first);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(scope.read(connection)!.dialled, same(next.dialled));
    await harness.stop();
  });

  test("the server's name is asked for again after a failure of a kind the "
      "app never met", () async {
    final harness = await Harness.start();
    final ann = await harness.holderOn("ann@example.org");
    final held = await ann.device.scope.until<Session, SessionSignedIn>(
      session,
    );
    final raising = RaisingChannel(harness.channel)..raising.add("ServerName");
    final client = OwnSecretClient(
      server: Harness.server,
      channel: raising,
    ).provenBy(KeyProver.of(Harness.cipher, held.device));
    await expectLater(client.keptDays(), throwsStateError);
    expect(await client.keptDays(), World.daysKept);
    expect(raising.raised, 1);
    await harness.stop();
  });
}
