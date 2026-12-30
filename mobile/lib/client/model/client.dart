import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart" show ClientChannelBase;
import "package:grpc/grpc_or_grpcweb.dart" show GrpcOrGrpcWebClientChannel;
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/model/classified.dart";
import "package:ownsecret/client/model/proven_calls.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pbgrpc.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pbgrpc.dart";
import "package:ownsecret/gen/ownsecret/v1/entry.pbgrpc.dart";
import "package:ownsecret/gen/ownsecret/v1/link.pbgrpc.dart";
import "package:ownsecret/gen/ownsecret/v1/server.pbgrpc.dart";
import "package:ownsecret/gen/ownsecret/v1/share.pbgrpc.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pbgrpc.dart";

final class OwnSecretClient {
  factory OwnSecretClient({
    required ServerAddress server,
    ClientChannelBase? channel,
  }) {
    final dialled = channel ?? _dial(server);
    return OwnSecretClient._(
      server: server,
      channel: dialled,
      names: ServerClient(dialled),
      proving: const [],
    );
  }

  OwnSecretClient._({
    required this.server,
    required ClientChannelBase channel,
    required this.names,
    required List<ClientInterceptor> proving,
    this._said,
  }) : _channel = channel,
       accounts = AccountsClient(channel, interceptors: proving),
       devices = DevicesClient(channel, interceptors: proving),
       entries = EntriesClient(channel, interceptors: proving),
       links = LinksClient(channel, interceptors: proving),
       shares = SharesClient(channel, interceptors: proving),
       sync = SyncClient(channel, interceptors: proving);

  static const buildIdKey = "ownsecret-build-id";

  static const buildId = String.fromEnvironment(
    "ownsecret.buildId",
    defaultValue: "dev",
  );

  static const unaryDeadline = Duration(seconds: 20);

  static const answerDeadline = Duration(minutes: 5);

  static const _bytesInAMilli = 32;

  static Duration within(int bytes) =>
      unaryDeadline + Duration(milliseconds: bytes ~/ _bytesInAMilli);

  static const callAttempts = 4;

  static const presentForm = 2;

  static const firstBackoff = Duration(milliseconds: 200);

  final ServerAddress server;

  final ClientChannelBase _channel;

  final Future<ServerNameResponse>? _said;

  final ServerClient names;

  final AccountsClient accounts;

  final DevicesClient devices;

  final EntriesClient entries;

  final LinksClient links;

  final SharesClient shares;

  final SyncClient sync;

  OwnSecretClient provenBy(Prover prover, {void Function()? lost}) {
    final said = Future(_asked)..ignore();
    return OwnSecretClient._(
      server: server,
      channel: _channel,
      names: names,
      said: said,
      proving: [
        ProvenCalls(
          prover,
          said.then((answer) => Bytes.of(answer.name))..ignore(),
          () async => Bytes.of((await _asked()).name),
          lost ?? () {},
        ),
      ],
    );
  }

  Future<bool> takesPresentKeys() async =>
      (await _answer()).form >= presentForm;

  Future<int> keptDays() async => (await _answer()).keptDays;

  Future<ServerNameResponse> _answer() async {
    try {
      return await (_said ?? _asked());
    } on Object catch (_) {
      return _asked();
    }
  }

  Future<ServerNameResponse> _asked() =>
      names.serverName(ServerNameRequest(), options: unary());

  CallOptions unary() => _unary();

  CallOptions reading() =>
      CallOptions(metadata: _metadata, timeout: answerDeadline);

  CallOptions stream() => CallOptions(metadata: _metadata);

  Future<void> close() => _channel.shutdown();

  Future<void> cut() => _channel.terminate();

  static Future<T> retrying<T>(
    Future<T> Function() call, {
    bool Function(GrpcError error) worth = _worthAnotherTry,
  }) => _attempt(call, worth, 1, firstBackoff);

  static bool _worthAnotherTry(GrpcError error) => error.worthAnotherTry;

  static Future<T> _attempt<T>(
    Future<T> Function() call,
    bool Function(GrpcError error) worth,
    int attempt,
    Duration backoff,
  ) async {
    try {
      return await call();
    } on GrpcError catch (error) {
      if (attempt >= callAttempts || !worth(error)) {
        rethrow;
      }
      await Future<void>.delayed(backoff);
      return _attempt(call, worth, attempt + 1, backoff * 2);
    }
  }

  static ClientChannelBase _dial(ServerAddress server) {
    final url = server.url;
    return GrpcOrGrpcWebClientChannel.toSingleEndpoint(
      host: url.host,
      port: url.hasPort ? url.port : 443,
      transportSecure: true,
    );
  }

  static CallOptions _unary() =>
      CallOptions(metadata: _metadata, timeout: unaryDeadline);

  static const _metadata = {buildIdKey: buildId};
}
