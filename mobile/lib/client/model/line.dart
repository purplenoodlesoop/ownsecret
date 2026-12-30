import "dart:async";
import "dart:io";

import "package:grpc/grpc.dart";
import "package:http2/transport.dart";
import "package:ownsecret/app/foregrounds.dart";

final class Waits {
  const Waits({
    this.handshake = const Duration(seconds: 8),
    this.settling = const Duration(seconds: 1),
    this.lull = const Duration(seconds: 10),
    this.answer = const Duration(seconds: 5),
  });

  final Duration handshake;

  final Duration settling;

  final Duration lull;

  final Duration answer;
}

final class Line {
  Line(this._socket, this._foregrounds, this._waits)
    : transport = ClientTransportConnection.viaSocket(_socket) {
    _heard = transport.onFrameReceived.asBroadcastStream();
    _asking = Timer.periodic(_waits.lull, (_) {
      if (!_foregrounds.isHidden) {
        unawaited(probe());
      }
    });
    unawaited(
      _socket.done
          .then((_) {}, onError: (Object _) {})
          .whenComplete(_asking.cancel),
    );
  }

  final Socket _socket;

  final Foregrounds _foregrounds;

  final Waits _waits;

  final ClientTransportConnection transport;

  late final Stream<void> _heard;

  late final Timer _asking;

  var _isProbed = false;

  Future<void> get over => _socket.done.then((_) {}, onError: (Object _) {});

  Future<void> probe() async {
    if (_isProbed) {
      return;
    }
    final asked = _pinged();
    if (asked == null) {
      return;
    }
    _isProbed = true;
    try {
      final heard = _heard.first.timeout(_waits.answer);
      await Future.any([heard, asked]);
    } on TimeoutException {
      cut();
    } on Object {
      return;
    } finally {
      _isProbed = false;
    }
  }

  Future<void>? _pinged() => runZonedGuarded(transport.ping, (_, _) {});

  void cut() {
    transport.terminate().ignore();
    _socket.destroy();
  }
}

final class Dialling {
  Dialling(this._dial, this._waits);

  final Future<Socket> Function() _dial;

  final Waits _waits;

  final _first = Completer<Socket>();

  final _since = Stopwatch();

  var _underWay = 0;

  Future<Socket> get first => _first.future;

  void urge() {
    if (_first.isCompleted ||
        _since.isRunning && _since.elapsed < _waits.settling) {
      return;
    }
    _since
      ..reset()
      ..start();
    unawaited(_attempt());
  }

  Future<void> _attempt() async {
    _underWay += 1;
    try {
      final reached = await _dial();
      if (_first.isCompleted) {
        reached.destroy();
      } else {
        _first.complete(reached);
      }
    } on Object catch (error, trace) {
      if (_underWay == 1 && !_first.isCompleted) {
        _first.completeError(error, trace);
      }
    } finally {
      _underWay -= 1;
    }
  }
}

final class Lines implements ClientTransportConnector {
  Lines({
    required this.host,
    required this.port,
    required this.credentials,
    required this.foregrounds,
    required this.waits,
  });

  final String host;

  final int port;

  final ChannelCredentials credentials;

  final Foregrounds foregrounds;

  final Waits waits;

  final _open = <Line>{};

  final _over = Completer<void>();

  Dialling? _dialling;

  Line? _latest;

  @override
  String get authority =>
      credentials.authority ?? (port == 443 ? host : "$host:$port");

  @override
  Future<void> get done => _latest?.over ?? _over.future;

  @override
  Future<ClientTransportConnection> connect() async {
    final dialling = Dialling(_dialled, waits);
    _dialling = dialling;
    dialling.urge();
    try {
      final line = Line(await dialling.first, foregrounds, waits);
      _latest = line;
      _open.add(line);
      unawaited(line.over.whenComplete(() => _open.remove(line)));
      return line.transport;
    } finally {
      _dialling = null;
    }
  }

  void urge() {
    _dialling?.urge();
    probe();
  }

  void probe() {
    for (final line in _open) {
      unawaited(line.probe());
    }
  }

  @override
  void shutdown() => _latest?.cut();

  Future<Socket> _dialled() async {
    final started = Stopwatch()..start();
    final plain = await Socket.connect(host, port, timeout: waits.handshake);
    plain.setOption(SocketOption.tcpNoDelay, true);
    final context = credentials.securityContext;
    if (context == null) {
      return plain;
    }
    final secured = SecureSocket.secure(
      plain,
      host: credentials.authority ?? host,
      context: context,
      onBadCertificate: (certificate) =>
          credentials.onBadCertificate?.call(certificate, authority) ?? false,
    );
    return secured.timeout(
      waits.handshake - started.elapsed,
      onTimeout: () {
        unawaited(
          secured.then((late) => late.destroy(), onError: (Object _) {}),
        );
        throw TimeoutException("The server did not answer the handshake.");
      },
    );
  }
}
