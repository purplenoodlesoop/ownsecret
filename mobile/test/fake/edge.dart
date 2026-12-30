import "dart:async";
import "dart:convert";
import "dart:io";

import "package:flutter/foundation.dart";
import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart";
import "package:http2/transport.dart";
import "package:ownsecret/client/model/steady_channel.dart";

import "foregrounds.dart";
import "transport/wire.dart";

final class Edge {
  Edge._(this._listening, this._server) {
    _listening.listen(_take);
  }

  static Future<Edge> before(ConnectionServer server) async =>
      Edge._(await ServerSocket.bind(InternetAddress.loopbackIPv4, 0), server);

  static const native = "application/grpc";

  static const web = "application/grpc-web+proto";

  static const plainly = ChannelOptions(
    credentials: ChannelCredentials.insecure(),
  );

  final ServerSocket _listening;

  final ConnectionServer _server;

  final _open = <Socket>{};

  final ValueNotifier<bool> _isOutside = ValueNotifier(false);

  SteadyChannel get channel => SteadyChannel(
    host: _listening.address.address,
    port: _listening.port,
    foregrounds: TestForegrounds(),
    credentials: plainly.credentials,
  );

  ClientChannel get nativeChannel => ClientChannel(
    _listening.address,
    port: _listening.port,
    options: plainly,
  );

  void moveOutside() => _move(isOutside: true);

  void moveInside() => _move(isOutside: false);

  void _move({required bool isOutside}) {
    _isOutside.value = isOutside;
    for (final socket in _open.toList()) {
      socket.destroy();
    }
  }

  Future<void> close() async {
    _move(isOutside: _isOutside.value);
    await _listening.close();
  }

  void _take(Socket socket) {
    final refusesNative = _isOutside.value;
    final over = socket.done.then((_) {}, onError: (Object _) {});
    _open.add(socket);
    unawaited(over.whenComplete(() => _open.remove(socket)));
    ServerTransportConnection.viaSocket(socket).incomingStreams.listen(
      (call) => unawaited(_answer(call, over, refusesNative: refusesNative)),
      onError: (Object _) {},
    );
  }

  Future<void> _answer(
    ServerTransportStream call,
    Future<void> over, {
    required bool refusesNative,
  }) async {
    final wire = Wire();
    call.onTerminated = (_) => wire.cut();
    unawaited(over.whenComplete(wire.cut));
    final asked = StreamIterator(call.incomingMessages);
    if (!await asked.moveNext()) {
      return;
    }
    final headers = (asked.current as HeadersStreamMessage).headers;
    final isWeb = headers.any((one) => one.says("content-type", web));
    if (refusesNative && !isWeb) {
      call
        ..sendHeaders([
          Header.ascii(":status", "403"),
          Header.ascii("content-type", "text/html"),
        ])
        ..sendData(ascii.encode("<h1>Forbidden</h1>"), endStream: true);
      return;
    }
    _server.serveStream_(stream: WireServerSide(wire, call.id));
    wire.toServer.add(HeadersStreamMessage(headers.typed(native)));
    unawaited(_relay(wire, call, isWeb: isWeb));
    while (await asked.moveNext()) {
      wire.toServer.add(asked.current);
    }
    await wire.toServer.close();
  }

  Future<void> _relay(
    Wire wire,
    ServerTransportStream call, {
    required bool isWeb,
  }) async {
    final answers = StreamIterator(wire.toClient.stream);
    if (await answers.moveNext()) {
      final first = answers.current as HeadersStreamMessage;
      call.sendHeaders(isWeb ? first.headers.typed(web) : first.headers);
    }
    while (await answers.moveNext()) {
      final answer = answers.current;
      call.outgoingMessages.add(
        isWeb && answer is HeadersStreamMessage
            ? DataStreamMessage(answer.headers.asWebTrailers)
            : answer,
      );
    }
    await call.outgoingMessages.close();
  }
}

extension on Header {
  bool says(String name, String value) =>
      ascii.decode(this.name) == name && ascii.decode(this.value) == value;
}

extension on List<Header> {
  List<Header> typed(String contentType) => [
    for (final header in this)
      if (ascii.decode(header.name) == "content-type")
        Header.ascii("content-type", contentType)
      else
        header,
  ];

  List<int> get asWebTrailers => frame(
    ascii.encode(
      [
        for (final header in this)
          "${ascii.decode(header.name)}:${ascii.decode(header.value)}\r\n",
      ].join(),
    ),
  )..first = 0x80;
}
