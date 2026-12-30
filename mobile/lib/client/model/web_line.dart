import "dart:async";
import "dart:convert";
import "dart:typed_data";

import "package:grpc/grpc.dart";
// The package reads gRPC-Web for browsers alone, and does not export it.
// ignore: implementation_imports
import "package:grpc/src/client/transport/web_streams.dart";
import "package:http2/transport.dart";

final class WebConnector implements ClientTransportConnector {
  const WebConnector(this._next);

  final ClientTransportConnector _next;

  @override
  Future<ClientTransportConnection> connect() async =>
      WebLine(await _next.connect());

  @override
  String get authority => _next.authority;

  @override
  Future<void> get done => _next.done;

  @override
  void shutdown() => _next.shutdown();
}

final class WebLine implements ClientTransportConnection {
  const WebLine(this._next);

  static const contentType = "application/grpc-web";

  final ClientTransportConnection _next;

  @override
  ClientTransportStream makeRequest(
    List<Header> headers, {
    bool endStream = false,
  }) => WebStream(
    _next.makeRequest([
      for (final header in headers)
        if (!_isOfNative(header)) header,
      Header.ascii("content-type", "$contentType+proto"),
      Header.ascii("x-grpc-web", "1"),
    ], endStream: endStream),
  );

  static bool _isOfNative(Header header) =>
      const {"content-type", "te"}.contains(ascii.decode(header.name));

  @override
  bool get isOpen => _next.isOpen;

  @override
  Future<void> ping() => _next.ping();

  @override
  set onActiveStateChanged(ActiveStateHandler callback) =>
      _next.onActiveStateChanged = callback;

  @override
  Future<void> get onInitialPeerSettingsReceived =>
      _next.onInitialPeerSettingsReceived;

  @override
  Stream<int> get onPingReceived => _next.onPingReceived;

  @override
  Stream<void> get onFrameReceived => _next.onFrameReceived;

  @override
  Future<void> finish() => _next.finish();

  @override
  Future<void> terminate([int? errorCode, String? message]) =>
      _next.terminate(errorCode, message);

  @override
  int? get peerMaxConcurrentStreams => _next.peerMaxConcurrentStreams;
}

final class WebStream extends ClientTransportStream {
  WebStream(this._next);

  final ClientTransportStream _next;

  @override
  Stream<StreamMessage> get incomingMessages =>
      Stream.eventTransformed(_next.incomingMessages, WebAnswer.new);

  @override
  StreamSink<StreamMessage> get outgoingMessages => _next.outgoingMessages;

  @override
  int get id => _next.id;

  @override
  Stream<TransportStreamPush> get peerPushes => _next.peerPushes;

  @override
  set onTerminated(void Function(int?) value) => _next.onTerminated = value;

  @override
  void terminate() => _next.terminate();
}

final class WebAnswer implements EventSink<StreamMessage> {
  WebAnswer(this._native);

  final EventSink<StreamMessage> _native;

  Sink<ByteBuffer>? _body;

  @override
  void add(StreamMessage message) {
    final body = _body;
    if (body != null && message is DataStreamMessage) {
      body.add(Uint8List.fromList(message.bytes).buffer);
      return;
    }
    if (message is HeadersStreamMessage && _isWeb(message)) {
      _body = GrpcWebDecoder().startChunkedConversion(NativeAnswer(_native));
    }
    _native.add(message);
  }

  static bool _isWeb(HeadersStreamMessage message) => message.headers.any(
    (header) =>
        ascii.decode(header.name) == "content-type" &&
        utf8.decode(header.value).startsWith(WebLine.contentType),
  );

  @override
  void addError(Object error, [StackTrace? trace]) =>
      _native.addError(error, trace);

  @override
  void close() => _body == null ? _native.close() : _body?.close();
}

final class NativeAnswer implements Sink<GrpcMessage> {
  const NativeAnswer(this._native);

  static final _encoder = GrpcHttpEncoder();

  final EventSink<StreamMessage> _native;

  @override
  void add(GrpcMessage message) => _native.add(_encoder.convert(message));

  @override
  void close() => _native.close();
}
