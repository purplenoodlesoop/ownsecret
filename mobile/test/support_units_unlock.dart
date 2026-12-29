import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:ownsecret/app/foregrounds.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/session/model/store_enforcement.dart";
import "package:ownsecret/session/store/enforcement.dart";
import "package:ownsecret/unlock/model/frames.dart";
import "package:ownsecret/unlock/model/platform_credential.dart";
import "package:ownsecret/unlock/store/credential.dart";
import "package:ownsecret/unlock/store/frames.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/enforcement.dart";
import "fake/foregrounds.dart";

final class CountingCredential implements PlatformCredential {
  CountingCredential({required this.has, required bool answer})
    : _answers = ((_) => answer);

  CountingCredential.inTurn({required this.has, required List<bool> answers})
    : _answers = ((asked) => answers[min(asked, answers.length) - 1]);

  final bool has;

  final bool Function(int) _answers;
  final _reasons = <String>[];

  int get asked => _reasons.length;

  @override
  Future<bool> offered() async => has;

  @override
  Future<bool> ask(String reason) async {
    _reasons.add(reason);
    return _answers(asked);
  }
}

final class AbsentCredential implements PlatformCredential {
  const AbsentCredential();

  @override
  Future<bool> offered() => throw UnimplementedError("no such channel");

  @override
  Future<bool> ask(String reason) =>
      throw UnimplementedError("no such channel");
}

extension UnlockScope on PlatformCredential {
  Scope scopeOn(
    TestForegrounds screen, {
    StoreAsking asks = StoreAsking.never,
  }) => Scope(
    overrides: {
      unlock,
      platformCredential.overrideWith(
        Store<PlatformCredential>.accum((_) => this),
      ),
      storeEnforcement.overrideWith(
        Store<StoreEnforcement>.accum((_) => asks.enforcement),
      ),
      frames.overrideWith(Store<Frames>.accum((_) => const DrawnFrames())),
      foregrounds.overrideWith(Store<Foregrounds>.accum((_) => screen)),
    },
  );
}
