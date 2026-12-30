import "dart:async";
import "dart:io";

import "package:flutter/foundation.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/app/foregrounds.dart";
import "package:ownsecret/client/model/line.dart";
import "package:ownsecret/client/model/steady_channel.dart";

final class Road {
  Road._(this._near, this._far) {
    _near.listen((socket) => unawaited(_carry(socket)));
  }

  static Future<Road> to(ServerSocket far) async =>
      Road._(await ServerSocket.bind(InternetAddress.loopbackIPv4, 0), far);

  static const waits = Waits(
    handshake: Duration(milliseconds: 600),
    settling: Duration(milliseconds: 100),
    lull: Duration(milliseconds: 200),
    answer: Duration(milliseconds: 300),
  );

  final ServerSocket _near;

  final ServerSocket _far;

  final _open = <ValueNotifier<bool>>{};

  final _carried = <int>[];

  int get port => _near.port;

  int get dialled => _carried.length;

  int get carried => _carried.fold(0, (sum, bytes) => sum + bytes);

  void swallow() {
    for (final passes in _open) {
      passes.value = false;
    }
    _open.clear();
  }

  SteadyChannel channel(
    Foregrounds foregrounds, {
    Waits waits = Road.waits,
    ChannelCredentials credentials = const ChannelCredentials.insecure(),
  }) => SteadyChannel(
    host: InternetAddress.loopbackIPv4.address,
    port: port,
    foregrounds: foregrounds,
    credentials: credentials,
    waits: waits,
  );

  Future<void> close() async {
    await _near.close();
    await _far.close();
  }

  Future<void> _carry(Socket near) async {
    final passes = ValueNotifier(true);
    final at = _carried.length;
    _carried.add(0);
    _open.add(passes);
    final far = await Socket.connect(_far.address, _far.port);
    void pass(Socket from, Socket to, {required bool isCounted}) => from.listen(
      (bytes) {
        if (isCounted) {
          _carried[at] += bytes.length;
        }
        if (passes.value) {
          to.add(bytes);
        }
      },
      onError: (Object _) {},
      onDone: () {
        if (passes.value) {
          to.destroy();
        }
      },
    );
    pass(near, far, isCounted: true);
    pass(far, near, isCounted: false);
  }
}
