import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/classified.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/call.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/model/sync.dart";

final syncChanged = Event<WatchResponse>();

final syncOpened = Event<void>();

final syncStepped = Event<({Session held, Duration wait})>();

final syncSilence = Store<Duration>.accum((_) => Sync.silence);

final watching = Store<Sync>.accum((ctx) {
  final waker = _Waker(StreamController<void>.broadcast());
  final looking = ctx.read(foregrounds).resumed.listen((_) => waker.wake());
  ctx.on(ctx.dispose).parallel((_) async* {
    await looking.cancel();
    await waker.end();
  });
  ctx
      .on(syncStepped)
      .restart((step) => ctx._follow(step.held, step.wait, waker));
  ctx
      .on(session)
      .run(
        (held) =>
            syncStepped(ctx, (held: held, wait: OwnSecretClient.firstBackoff)),
      );
  syncStepped(ctx, (
    held: ctx.read(session),
    wait: OwnSecretClient.firstBackoff,
  ));
  return const Sync.idle();
});

final class _Waker {
  const _Waker(this._wakes);

  final StreamController<void> _wakes;

  bool get over => _wakes.isClosed;

  void wake() => _wakes.add(null);

  Future<void> end() => _wakes.close();

  Future<void> pause(Duration wait) async {
    if (over) {
      return;
    }
    await _wakes.stream.first
        .timeout(wait, onTimeout: () {})
        .then((_) {}, onError: (Object _) {});
  }
}

extension on StoreAcc<Sync> {
  Stream<Edit<Sync>> _follow(Session held, Duration wait, _Waker waker) async* {
    if (held is! SessionSignedIn) {
      yield (_) => const Sync.idle();
      return;
    }
    final changes = StreamIterator(
      streamingFrom(
        held.account.server,
        KeyProver.of(read(cipher), held.device),
        (client) => client.sync.watch(WatchRequest(), options: client.stream()),
      ).timeout(read(syncSilence)),
    );
    try {
      yield* _watched(held, wait, waker, changes);
    } finally {
      await changes.cancel();
    }
  }

  Stream<Edit<Sync>> _watched(
    SessionSignedIn held,
    Duration wait,
    _Waker waker,
    StreamIterator<WatchResponse> changes,
  ) async* {
    final bool opened;
    try {
      opened = await changes.moveNext();
    } on Object catch (error) {
      yield* _ended(held, error, waker);
      yield* _again(held, wait, waker);
      return;
    }
    if (waker.over) {
      return;
    }
    if (!opened) {
      yield* _lost(const Reach.unreachable(Sync.closedReason));
      yield* _again(held, wait, waker);
      return;
    }
    reachObserved(this, const Reach.reachable());
    syncOpened(this);
    yield (_) => const Sync.live();
    syncChanged(this, changes.current);
    yield* _relay(held, changes, waker);
  }

  Stream<Edit<Sync>> _relay(
    SessionSignedIn held,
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
      if (error is GrpcError && error.isRejection) {
        yield* _ended(held, error, waker);
        yield* _again(held, OwnSecretClient.firstBackoff, waker);
        return;
      }
      _redial(held, OwnSecretClient.firstBackoff, waker);
      return;
    }
    _step(held, OwnSecretClient.firstBackoff, waker);
  }

  Stream<Edit<Sync>> _again(
    SessionSignedIn held,
    Duration wait,
    _Waker waker,
  ) async* {
    if (waker.over || current is SyncIdle) {
      return;
    }
    await waker.pause(wait);
    _redial(held, Sync.longer(wait), waker);
  }

  void _redial(SessionSignedIn held, Duration wait, _Waker waker) {
    if (waker.over || current is SyncIdle) {
      return;
    }
    if (read(connection)?.dialled case final lost?) {
      serverRedialled(this, lost);
    }
    _step(held, wait, waker);
  }

  void _step(SessionSignedIn held, Duration wait, _Waker waker) {
    if (waker.over || current is SyncIdle) {
      return;
    }
    syncStepped(this, (held: held, wait: wait));
  }

  Stream<Edit<Sync>> _ended(
    SessionSignedIn held,
    Object error,
    _Waker waker,
  ) async* {
    if (waker.over) {
      return;
    }
    if (error is GrpcError &&
        error.isRejection &&
        await isRemoved(
          held.account.server,
          KeyProver.of(read(cipher), held.device),
        )) {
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
