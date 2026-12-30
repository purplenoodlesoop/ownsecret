import "dart:async";
import "dart:math";

import "package:flutter/foundation.dart";
import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart";

import "transport/in_process.dart";

export "transport/in_process.dart";

final class RaisingChannel extends ClientChannelBase {
  RaisingChannel(this._next);

  final ClientChannelBase _next;

  final raising = <String>{};

  final ValueNotifier<int> _raised = ValueNotifier(0);

  int get raised => _raised.value;

  @override
  ClientCall<Q, R> createCall<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
  ) {
    if (raising.remove(method.path.split("/").last)) {
      _raised.value = _raised.value + 1;
      throw StateError("A failure of a kind the app has never met.");
    }
    return _next.createCall(method, requests, options);
  }

  @override
  ClientConnection createConnection() =>
      throw StateError("Every call goes to the channel behind this one.");
}

final class SharedChannel extends ClientChannelBase {
  SharedChannel(this._next);

  final ClientChannelBase _next;

  @override
  ClientCall<Q, R> createCall<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
  ) => _next.createCall(method, requests, options);

  @override
  ClientConnection createConnection() =>
      throw StateError("Every call goes to the channel behind this one.");
}

final class InFlight extends ServerInterceptor {
  final ValueNotifier<int> _open = ValueNotifier(0);

  final ValueNotifier<int> most = ValueNotifier(0);

  bool get quiet => _open.value == 0;

  @override
  Stream<R> intercept<Q, R>(
    ServiceCall call,
    ServiceMethod<Q, R> method,
    Stream<Q> requests,
    ServerStreamingInvoker<Q, R> invoker,
  ) async* {
    if (method.streamingResponse) {
      yield* invoker(call, method, requests);
      return;
    }
    _open.value = _open.value + 1;
    most.value = max(most.value, _open.value);
    try {
      yield* invoker(call, method, requests);
    } finally {
      _open.value = _open.value - 1;
    }
  }
}

final class Faults extends ServerInterceptor {
  final unheard = <String>{};

  final unanswered = <String>{};

  final silent = <String>{};

  final refusing = <String, GrpcError>{};

  final slow = <String, Future<void>>{};

  final ValueNotifier<Duration> distance = ValueNotifier(Duration.zero);

  static const _lost = GrpcError.unavailable("The line is gone.");

  @override
  Stream<R> intercept<Q, R>(
    ServiceCall call,
    ServiceMethod<Q, R> method,
    Stream<Q> requests,
    ServerStreamingInvoker<Q, R> invoker,
  ) async* {
    if (!method.streamingResponse && distance.value > Duration.zero) {
      await Future<void>.delayed(distance.value);
    }
    if (unheard.contains(method.name)) {
      throw _lost;
    }
    if (refusing[method.name] case final refusal?) {
      throw refusal;
    }
    if (silent.contains(method.name)) {
      await Completer<void>().future;
    }
    if (slow.remove(method.name) case final wait?) {
      final answers = await invoker(call, method, requests).toList();
      await wait;
      yield* Stream.fromIterable(answers);
      return;
    }
    if (!unanswered.contains(method.name)) {
      yield* invoker(call, method, requests);
      return;
    }
    await invoker(call, method, requests).drain<void>();
    throw _lost;
  }
}

final class SwitchedChannel extends ClientChannelBase {
  SwitchedChannel(this._on) : _off = UnreachableChannel();

  final ClientChannelBase _on;

  final ClientChannelBase _off;

  final ValueNotifier<bool> _up = ValueNotifier(false);

  void up() => _up.value = true;

  void down() => _up.value = false;

  @override
  ClientCall<Q, R> createCall<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
  ) => (_up.value ? _on : _off).createCall(method, requests, options);

  @override
  ClientConnection createConnection() =>
      throw StateError("Every call goes to the channel behind this one.");
}
