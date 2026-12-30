import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/finishing/model/finishing.dart";
import "package:ownsecret/finishing/store/finishing.dart";
import "package:ownsecret/session/store/enforcement.dart";
import "package:ownsecret/unlock/model/unlock.dart";
import "package:ownsecret/unlock/store/answered.dart";
import "package:ownsecret/unlock/store/credential.dart";
import "package:ownsecret/unlock/store/frames.dart";

final unlockAsked = Event<void>();

final unlockReturned = Event<Duration>();

final lockAsked = Event<void>();

final exitAsked = Event<Completer<void>>();

final unlockRefused = Event<void>();

final unlockForgotten = Event<void>();

final unlock = Store<Unlock>.accum((ctx) {
  ctx.read(storeHasAnswered);
  final returns = ctx
      .read(foregrounds)
      .resumed
      .listen((away) => unlockReturned(ctx, away));
  final exits = ctx
      .read(foregrounds)
      .exits
      .listen((ready) => exitAsked(ctx, ready));
  ctx.on(ctx.dispose).parallel((_) async* {
    await returns.cancel();
    await exits.cancel();
  });
  ctx.on(exitAsked).parallel((ready) async* {
    final work = ctx.read(finishing);
    if (work is FinishingWorking) {
      yield (_) => const Unlock.locked();
      await work.over.timeout(ctx.read(finishingLimit), onTimeout: () {});
    }
    ready.complete();
  });
  ctx.on(unlockReturned).drop((away) async* {
    if (away < Unlock.absence || ctx.current is! UnlockOpened) {
      return;
    }
    yield* ctx._afresh();
  });
  ctx.on(lockAsked).drop((_) async* {
    if (ctx.current is! UnlockOpened) {
      return;
    }
    yield* ctx._afresh();
  });
  ctx.on(unlockAsked).drop((_) async* {
    if (ctx.current is UnlockOpened) {
      return;
    }
    final awaited = await ctx._answer();
    yield (_) => awaited;
  });
  ctx.on(unlockRefused).set((_) => const Unlock.refused());
  ctx.on(unlockForgotten).parallel((_) async* {
    if (ctx.current is UnlockRefused) {
      yield (_) => const Unlock.opened();
    }
  });
  unlockAsked(ctx);
  return const Unlock.locked();
});

extension on StoreAcc<Unlock> {
  Stream<Edit<Unlock>> _afresh() async* {
    yield (_) => const Unlock.locked();
    await read(frames).drawn();
    final awaited = await _answer();
    yield (_) => awaited;
  }

  Future<Unlock> _answer() async {
    if (await _storeAsks()) {
      return const Unlock.opened();
    }
    final credential = read(platformCredential);
    try {
      if (!await credential.offered()) {
        return const Unlock.opened();
      }
    } on Object catch (_) {
      return const Unlock.opened();
    }
    try {
      return await credential.ask("Unlock OwnSecret")
          ? const Unlock.opened()
          : const Unlock.refused();
    } on Object catch (_) {
      return const Unlock.refused();
    }
  }

  Future<bool> _storeAsks() async {
    final enforcement = read(storeEnforcement);
    try {
      return read(storeHasAnswered)
          ? await enforcement.asksEveryRead()
          : await enforcement.enforced();
    } on Object catch (_) {
      return false;
    }
  }
}
