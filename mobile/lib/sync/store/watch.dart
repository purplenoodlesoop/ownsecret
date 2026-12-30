import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/classified.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/store/call.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/model/sync.dart";

final syncChanged = Event<WatchResponse>();

final syncOpened = Event<void>();

final syncStepped = Event<Duration>();

final syncSilence = Store<Duration>.accum((_) => Sync.silence);

final watching = Store<Sync>.accum((ctx) {
  final waker = _Waker(StreamController<void>.broadcast());
  final returns = ctx.read(foregrounds).resumed.listen((_) {
    waker.wake();
    if (ctx.current is SyncIdle) {
      ctx._begin();
    }
  });
  ctx.on(ctx.dispose).parallel((_) async* {
    await returns.cancel();
    await waker.end();
  });
  ctx.on(syncStepped).restart((wait) => ctx._follow(wait, waker));
  ctx.on(connection).run((now) {
    if (now == null || ctx.current is! SyncLost) {
      ctx._begin();
    }
  });
  ctx.on(serverDialled).run((_) => ctx._begin());
  ctx.on(reachObserved).run((seen) {
    if (seen is ReachReachable) {
      waker.wake();
    }
  });
  ctx._begin();
  return const Sync.idle();
});

final class _Waker {
  const _Waker(this._wakes);

  final StreamController<void> _wakes;

  bool get over => _wakes.isClosed;

  void wake() => _wakes.add(null);

  Future<void> end() => _wakes.close();

  Future<void> pause(Duration wait, {required bool isHidden}) async {
    if (over) {
      return;
    }
    final woken = _wakes.stream.first.then((_) {}, onError: (Object _) {});
    await (isHidden ? woken : woken.timeout(wait, onTimeout: () {}));
  }
}

extension on StoreAcc<Sync> {
  void _begin() => syncStepped(this, OwnSecretClient.firstBackoff);

  Stream<Edit<Sync>> _follow(Duration wait, _Waker waker) async* {
    final held = read(connection);
    if (held == null || read(foregrounds).isResting) {
      yield (_) => const Sync.idle();
      return;
    }
    final changes = StreamIterator(
      held.client.sync
          .watch(WatchRequest(), options: held.client.stream())
          .timeout(read(syncSilence)),
    );
    try {
      yield* _watched(held, wait, waker, changes);
    } finally {
      await changes.cancel();
    }
  }

  Stream<Edit<Sync>> _watched(
    Connection held,
    Duration wait,
    _Waker waker,
    StreamIterator<WatchResponse> changes,
  ) async* {
    final bool opened;
    try {
      opened = await changes.moveNext();
    } on Object catch (error) {
      yield (now) => now;
      yield* _ended(held, error, waker);
      yield* _again(wait, waker);
      return;
    }
    yield (now) => now;
    if (waker.over) {
      return;
    }
    if (!opened) {
      yield* _lost(const Reach.unreachable(Sync.closedReason));
      yield* _again(wait, waker);
      return;
    }
    reachObserved(this, const Reach.reachable());
    syncOpened(this);
    yield (_) => const Sync.live();
    syncChanged(this, changes.current);
    yield* _relay(held, changes, waker);
  }

  Stream<Edit<Sync>> _relay(
    Connection held,
    StreamIterator<WatchResponse> changes,
    _Waker waker,
  ) async* {
    try {
      while (await changes.moveNext()) {
        if (waker.over) {
          return;
        }
        reachObserved(this, const Reach.reachable());
        syncChanged(this, changes.current);
      }
    } on Object catch (error) {
      yield (now) => now;
      if (error is GrpcError && error.isRejection) {
        yield* _ended(held, error, waker);
        yield* _again(OwnSecretClient.firstBackoff, waker);
        return;
      }
    }
    yield (now) => now;
    _step(OwnSecretClient.firstBackoff, waker);
  }

  Stream<Edit<Sync>> _again(Duration wait, _Waker waker) async* {
    if (waker.over || current is SyncIdle) {
      return;
    }
    await waker.pause(wait, isHidden: read(foregrounds).isHidden);
    yield (now) => now;
    _step(Sync.longer(wait), waker);
  }

  void _step(Duration wait, _Waker waker) {
    if (waker.over || current is SyncIdle) {
      return;
    }
    syncStepped(this, wait);
  }

  Stream<Edit<Sync>> _ended(
    Connection held,
    Object error,
    _Waker waker,
  ) async* {
    if (waker.over) {
      return;
    }
    if (error is GrpcError &&
        error.isRejection &&
        await isRemoved(held.account.server, held.prover)) {
      sessionWiped(this);
      yield (_) => const Sync.idle();
      return;
    }
    yield* _lost(
      error is GrpcError
          ? error.reached
          : const Reach.unreachable(CallFailure.unreachableReason),
    );
  }

  Stream<Edit<Sync>> _lost(Reach reached) async* {
    reachObserved(this, reached);
    yield (_) => Sync.lost(reached.reason);
  }
}
