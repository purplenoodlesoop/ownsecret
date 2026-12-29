import "dart:async";

import "package:flutter/foundation.dart";
import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart";
import "package:http2/transport.dart";

import "wire.dart";

final class InProcessChannel extends ClientChannelBase {
  InProcessChannel(this.server);

  final ConnectionServer server;

  @override
  ClientConnection createConnection() => InProcessConnection(server);
}

final class UnreachableChannel extends ClientChannelBase {
  @override
  ClientConnection createConnection() => UnreachableConnection();
}

final class InProcessConnection implements ClientConnection {
  InProcessConnection(this._server);

  final ConnectionServer _server;
  final _open = <Wire>{};
  final ValueNotifier<int> _lastId = ValueNotifier(-1);
  final ValueNotifier<bool> _shut = ValueNotifier(false);

  @override
  String get authority => Wire.authority;

  @override
  String get scheme => "http";

  @override
  set onStateChanged(void Function(ConnectionState) cb) =>
      cb(ConnectionState.ready);

  @override
  void dispatchCall(ClientCall<Object?, Object?> call) {
    if (_shut.value) {
      call.onConnectionError("Connection shutting down.");
      return;
    }
    call.onConnectionReady(this);
  }

  @override
  GrpcTransportStream makeRequest(
    String path,
    Duration? timeout,
    Map<String, String> metadata,
    ErrorHandler onRequestFailure, {
    required CallOptions callOptions,
  }) {
    _lastId.value = _lastId.value + 2;
    final wire = Wire();
    _open.add(wire);
    unawaited(wire.over.whenComplete(() => _open.remove(wire)));
    _server.serveStream_(stream: WireServerSide(wire, _lastId.value));
    wire.toServer.add(
      HeadersStreamMessage(Wire.callHeaders(path, timeout, metadata)),
    );
    return WireClientSide(wire, onRequestFailure, callOptions.compression);
  }

  @override
  Future<void> shutdown() async => _shut.value = true;

  @override
  Future<void> terminate() async {
    _shut.value = true;
    for (final wire in _open.toList()) {
      wire.cut();
    }
  }
}

final class UnreachableConnection implements ClientConnection {
  @override
  String get authority => Wire.authority;

  @override
  String get scheme => "http";

  @override
  set onStateChanged(void Function(ConnectionState) cb) =>
      cb(ConnectionState.transientFailure);

  @override
  void dispatchCall(ClientCall<Object?, Object?> call) =>
      call.onConnectionError("Connection refused.");

  @override
  GrpcTransportStream makeRequest(
    String path,
    Duration? timeout,
    Map<String, String> metadata,
    ErrorHandler onRequestFailure, {
    required CallOptions callOptions,
  }) => throw StateError("Nothing answers here, so no call is ever made.");

  @override
  Future<void> shutdown() async {}

  @override
  Future<void> terminate() async {}
}
