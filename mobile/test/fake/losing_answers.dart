import "package:flutter/foundation.dart";
import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart";

import "transport.dart";

final class LosingAnswers extends ClientChannelBase {
  LosingAnswers(this._next, this._method, {required int after})
    : _left = ValueNotifier(after);

  final ClientChannelBase _next;

  final String _method;

  final ValueNotifier<int> _left;

  void mend() => _left.value = 1 << 30;

  @override
  ClientCall<Q, R> createCall<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
  ) {
    final call = _next.createCall(method, requests, options);
    if (!method.path.endsWith("/$_method")) {
      return call;
    }
    _left.value = _left.value - 1;
    if (_left.value >= 0) {
      return call;
    }
    call.response.drain<void>().ignore();
    return UnreachableChannel().createCall(
      method,
      Stream<Q>.empty(),
      CallOptions(),
    );
  }

  @override
  ClientConnection createConnection() =>
      throw StateError("Every call goes to the channel behind this one.");
}
