import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/classified.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/given_up.dart";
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
  final following = _Following();
  final returns = ctx.read(foregrounds).resumed.listen((_) {
    following.wake();
    if (ctx.current is SyncIdle) {
      ctx._begin();
    }
  });
  ctx.on(ctx.dispose).parallel((_) async* {
    await returns.cancel();
    await following.end();
  });
  ctx.on(syncStepped).restart((wait) {
    following.leave();
    return ctx._follow(wait, following);
  });
  ctx.on(connection).run((now) {
    if (now == null || ctx.current is! SyncLost) {
      ctx._begin();
    }
  });
  ctx.on(serverDialled).run((_) => ctx._begin());
  ctx.on(reachObserved).run((seen) {
    if (seen is ReachReachable) {
      following.wake();
    }
  });
  ctx._begin();
  return const Sync.idle();
});

final class _Following {
  final _wakes = StreamController<void>.broadcast();

  StreamIterator<WatchResponse>? _changes;

  bool get over => _wakes.isClosed;

  void wake() => _wakes.add(null);

  StreamIterator<WatchResponse> along(Stream<WatchResponse> stream) =>
      _changes = StreamIterator(stream);

  void leave() {
    unawaited(_changes?.cancel());
    _changes = null;
  }

  Future<void> end() {
    leave();
    return _wakes.close();
  }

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

  Stream<Edit<Sync>> _follow(Duration wait, _Following following) async* {
    yield (now) => now;
    final held = read(connection);
    if (held == null || read(foregrounds).isResting) {
      yield (_) => const Sync.idle();
      return;
    }
    final changes = following.along(
      _changesOver(held).timeout(read(syncSilence)),
    );
    try {
      yield* _watched(held, wait, following, changes);
    } finally {
      await changes.cancel();
    }
  }

  Stream<WatchResponse> _changesOver(Connection held) async* {
    yield* held.client.sync
        .watch(WatchRequest(), options: held.client.stream())
        .endingWithItsListener;
  }

  Stream<Edit<Sync>> _watched(
    Connection held,
    Duration wait,
    _Following following,
    StreamIterator<WatchResponse> changes,
  ) async* {
    final bool opened;
    try {
      opened = await changes.moveNext();
    } on Object catch (error) {
      yield (now) => now;
      yield* _ended(held, error, following);
      yield* _again(wait, following);
      return;
    }
    yield (now) => now;
    if (following.over) {
      return;
    }
    if (!opened) {
      yield* _lost(const Reach.unreachable(Sync.closedReason));
      yield* _again(wait, following);
      return;
    }
    reachObserved(this, const Reach.reachable());
    syncOpened(this);
    yield (_) => const Sync.live();
    syncChanged(this, changes.current);
    yield* _relay(held, changes, following);
  }

  Stream<Edit<Sync>> _relay(
    Connection held,
    StreamIterator<WatchResponse> changes,
    _Following following,
  ) async* {
    try {
      while (await changes.moveNext()) {
        if (following.over) {
          return;
        }
        reachObserved(this, const Reach.reachable());
        syncChanged(this, changes.current);
      }
    } on Object catch (error) {
      yield (now) => now;
      if (error is GrpcError && error.isRejection) {
        yield* _ended(held, error, following);
        yield* _again(OwnSecretClient.firstBackoff, following);
        return;
      }
    }
    yield (now) => now;
    _step(OwnSecretClient.firstBackoff, following);
  }

  Stream<Edit<Sync>> _again(Duration wait, _Following following) async* {
    if (following.over || current is SyncIdle) {
      return;
    }
    await following.pause(wait, isHidden: read(foregrounds).isHidden);
    yield (now) => now;
    _step(Sync.longer(wait), following);
  }

  void _step(Duration wait, _Following following) {
    if (following.over || current is SyncIdle) {
      return;
    }
    syncStepped(this, wait);
  }

  Stream<Edit<Sync>> _ended(
    Connection held,
    Object error,
    _Following following,
  ) async* {
    if (following.over) {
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
