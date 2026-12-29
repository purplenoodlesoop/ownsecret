import "dart:async";
import "dart:convert";

import "package:flutter/foundation.dart";
import "package:grpc/grpc_connection_interface.dart";
import "package:http2/transport.dart";

final class WireDirection implements StreamSink<StreamMessage> {
  final _held = StreamController<StreamMessage>();

  Stream<StreamMessage> get stream => _held.stream;

  @override
  Future<void> get done => _held.done;

  @override
  void add(StreamMessage message) {
    if (!_held.isClosed) {
      _held.add(message);
    }
  }

  @override
  void addError(Object error, [StackTrace? stackTrace]) {
    if (!_held.isClosed) {
      _held.addError(error, stackTrace);
    }
  }

  @override
  Future<void> addStream(Stream<StreamMessage> source) =>
      _held.addStream(source);

  @override
  Future<void> close() => _held.isClosed ? done : _held.close();
}

final class Wire {
  static const authority = "in-process";

  final toServer = WireDirection();

  final toClient = WireDirection();

  final _over = Completer<void>();

  final ValueNotifier<void Function(int?)?> whenCut = ValueNotifier(null);

  Future<void> get over => _over.future;

  void cut({bool told = true}) {
    if (_over.isCompleted) {
      return;
    }
    _over.complete();
    if (told) {
      whenCut.value?.call(null);
    }
    unawaited(toServer.close());
    unawaited(toClient.close());
  }

  static List<Header> callHeaders(
    String path,
    Duration? timeout,
    Map<String, String> metadata,
  ) => [
    _header(":method", "POST"),
    _header(":scheme", "http"),
    _header(":path", path),
    _header(":authority", authority),
    if (timeout != null) _header("grpc-timeout", toTimeoutString(timeout)),
    _header("content-type", "application/grpc"),
    _header("te", "trailers"),
    _header("user-agent", const ChannelOptions().userAgent),
    for (final one in metadata.entries) _header(one.key, one.value),
  ];

  static Header _header(String name, String value) =>
      Header(ascii.encode(name), utf8.encode(value));
}

final class WireServerSide extends ServerTransportStream {
  WireServerSide(this._wire, this.id) {
    unawaited(_wire.toClient.done.then((_) => _wire.cut(told: false)));
  }

  final Wire _wire;

  @override
  final int id;

  @override
  Stream<StreamMessage> get incomingMessages => _wire.toServer.stream;

  @override
  StreamSink<StreamMessage> get outgoingMessages => _wire.toClient;

  @override
  set onTerminated(void Function(int?) value) => _wire.whenCut.value = value;

  @override
  void terminate() => _wire.cut(told: false);

  @override
  bool get canPush => false;

  @override
  ServerTransportStream push(List<Header> requestHeaders) =>
      throw UnsupportedError("The contract asks for no server pushes.");
}

final class WireClientSide extends GrpcTransportStream {
  WireClientSide(this._wire, ErrorHandler onError, Codec? compression)
    : incomingMessages = _wire.toClient.stream
          .transform(GrpcHttpDecoder(forResponse: true))
          .transform(grpcDecompressor()) {
    _outgoing.stream
        .map((payload) => frame(payload, compression))
        .map<StreamMessage>(DataStreamMessage.new)
        .handleError(onError)
        .listen(
          _wire.toServer.add,
          onError: _wire.toServer.addError,
          onDone: () => unawaited(_wire.toServer.close()),
          cancelOnError: true,
        );
  }

  final Wire _wire;
  final _outgoing = StreamController<List<int>>();

  @override
  final Stream<GrpcMessage> incomingMessages;

  @override
  StreamSink<List<int>> get outgoingMessages => _outgoing.sink;

  @override
  Future<void> terminate() async {
    await _outgoing.close();
    _wire.cut();
  }
}
