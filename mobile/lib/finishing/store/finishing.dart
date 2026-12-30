import "package:caffeine/caffeine.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/finishing/model/finishing.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

final _workBegun = Event<void>();

final _workEnded = Event<void>();

final _lingeringOver = Event<({Lingering held, bool cut})>();

final finishingLimit = Store<Duration>.accum((_) => Finishing.limit);

final Store<Finishing> finishing = Store.accum((ctx) {
  ctx.on(_workBegun).set((_) => ctx.current.begun);

  ctx.on(_workEnded).parallel((_) async* {
    final before = ctx.current;
    yield (now) => now.ended;
    if (before is FinishingWorking && before.underWay == 1) {
      before.done.complete();
    }
  });

  ctx.on(sessionSealed).parallel((_) async* {
    final held = ctx.read(session);
    final dialled = ctx.read(connection);
    if (ctx.current is FinishingQuiet ||
        held is! SessionSignedIn ||
        dialled == null) {
      return;
    }
    final lingering = Lingering(session: held, connection: dialled);
    final former = ctx.current.lingering;
    final over = ctx.current.over;
    yield (now) => now.holding(lingering);
    if (former != null) {
      await former.connection.dialled.close();
    }
    final finished = await over
        .then((_) => true)
        .timeout(ctx.read(finishingLimit), onTimeout: () => false);
    _lingeringOver(ctx, (held: lingering, cut: !finished));
  });

  ctx.on(sessionWiped).run((_) {
    if (ctx.current.lingering case final held?) {
      _lingeringOver(ctx, (held: held, cut: true));
    }
  });

  ctx.on(_lingeringOver).parallel((ending) async* {
    yield (now) => now.lettingGo(ending.held);
    final dialled = ending.held.connection.dialled;
    await (ending.cut ? dialled.cut() : dialled.close());
  });

  ctx.on(ctx.dispose).parallel((_) async* {
    await ctx.current.lingering?.connection.dialled.close();
  });

  return const Finishing.quiet();
});

typedef AtHand = ({SessionSignedIn session, Vault vault});

extension Hands on StateSource {
  AtHand? get atHand {
    final held = read(session);
    final talking = read(vault);
    if (held is SessionSignedIn && talking != null) {
      return (session: held, vault: talking);
    }
    final lingering = held is SessionSignedOut
        ? null
        : read(finishing).lingering;
    return lingering == null
        ? null
        : (session: lingering.session, vault: lingering.connection.vault);
  }

  String unheld(String what) => read(session) is SessionSignedOut
      ? "This device holds no account."
      : "The app was locked before $what.";
}

extension Finish on StoreAcc<Object?> {
  Future<T> finishingOff<T>(Future<T> Function() act) async {
    read(finishing);
    _workBegun(this);
    try {
      return await act();
    } finally {
      _workEnded(this);
    }
  }
}
