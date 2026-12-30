import "dart:async";

import "package:grpc/grpc.dart";
import "package:ownsecret/app/foregrounds.dart";
import "package:ownsecret/client/model/line.dart";
import "package:ownsecret/client/model/web_line.dart";

final class SteadyChannel extends ClientTransportConnectorChannel {
  factory SteadyChannel({
    required String host,
    required int port,
    required Foregrounds foregrounds,
    ChannelCredentials credentials = const ChannelCredentials.secure(),
    Waits waits = const Waits(),
  }) => SteadyChannel._(
    Lines(
      host: host,
      port: port,
      credentials: credentials,
      foregrounds: foregrounds,
      waits: waits,
    ),
    credentials,
  );

  SteadyChannel._(this._lines, ChannelCredentials credentials)
    : super(
        WebConnector(_lines),
        options: ChannelOptions(credentials: credentials),
      ) {
    _returns = _lines.foregrounds.resumed.listen((_) => _lines.urge());
  }

  final Lines _lines;

  late final StreamSubscription<Duration> _returns;

  @override
  ClientCall<Q, R> createCall<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
  ) {
    _lines.urge();
    return super.createCall(method, requests, options);
  }

  @override
  Future<void> shutdown() {
    _lines.probe();
    unawaited(_returns.cancel());
    return super.shutdown();
  }

  @override
  Future<void> terminate() {
    unawaited(_returns.cancel());
    return super.terminate();
  }
}
