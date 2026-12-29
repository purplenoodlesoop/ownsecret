import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/model/sync.dart";
import "package:ownsecret/sync/store/watch.dart";

import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/steps.dart";

final class ReachSeen {
  const ReachSeen._(this._seen, this._reading);

  factory ReachSeen.of(Scope scope) {
    final seen = <Reach>[];
    return ReachSeen._(seen, scope.stream(reach).listen(seen.add));
  }

  final List<Reach> _seen;

  final StreamSubscription<Reach> _reading;

  Future<List<ReachUnreachable>> unreachable() async {
    await _reading.cancel();
    return _seen.whereType<ReachUnreachable>().toList();
  }
}

void main() {
  group("a stream that ends while the server answers", () {
    test("is followed by another with nothing said in between", () async {
      final harness = await Harness.start();
      final ann = await harness.holderOn("ann@example.org");
      await ann.device.scope.until<Sync, SyncLive>(watching);
      final hers = harness.world.byEmail(ann.email)!.devices.values.single;
      final seen = ReachSeen.of(ann.device.scope);

      final asked = harness.world.watchesAsked;
      harness.world.endWatches();
      await Harness.waitUntil(
        () => harness.world.watchesAsked > asked && hers.watchers.length == 1,
        "the device never followed the account down another stream",
      );

      expect(await seen.unreachable(), isEmpty);
      await harness.stop();
    });

    test("falls silent and is asked for again with nothing said", () async {
      final harness = await Harness.start();
      final phone = harness.device(
        also: {
          syncSilence.overrideWith(
            Store<Duration>.accum((_) => const Duration(milliseconds: 300)),
          ),
        },
      );
      await phone.scope.signUpWith("ann@example.org");
      await phone.scope.until<Sync, SyncLive>(watching);
      final seen = ReachSeen.of(phone.scope);

      final asked = harness.world.watchesAsked;
      await Harness.waitUntil(
        () => harness.world.watchesAsked >= asked + 2,
        "a silent stream was never given up on",
      );

      expect(await seen.unreachable(), isEmpty);
      await harness.stop();
    });
  });
}
