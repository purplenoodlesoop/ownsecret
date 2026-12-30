import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart" show ClientChannelBase;
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/model/classified.dart";
import "package:ownsecret/client/model/heeding_channel.dart";
import "package:ownsecret/client/model/proven_calls.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/model/remembered.dart";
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
    required ClientChannelBase channel,
  }) {
    final heeding = HeedingChannel(channel);
    final names = ServerClient(heeding);
    return OwnSecretClient._(
      server: server,
      channel: heeding,
      names: names,
      said: Remembered(() => _asked(names)),
      proving: const [],
    );
  }

  OwnSecretClient._({
    required this.server,
    required ClientChannelBase channel,
    required this.names,
    required List<ClientInterceptor> proving,
    required this._said,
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

  static const lastTry = Duration(seconds: 15);

  static const firstBackoff = Duration(milliseconds: 200);

  final ServerAddress server;

  final ClientChannelBase _channel;

  final Remembered<ServerNameResponse> _said;

  final ServerClient names;

  final AccountsClient accounts;

  final DevicesClient devices;

  final EntriesClient entries;

  final LinksClient links;

  final SharesClient shares;

  final SyncClient sync;

  OwnSecretClient provenBy(Prover prover, {void Function()? lost}) {
    final said = Remembered(() => _asked(names));
    return OwnSecretClient._(
      server: server,
      channel: _channel,
      names: names,
      said: said,
      proving: [
        ProvenCalls(
          prover,
          () async => Bytes.of((await said()).name),
          () async => Bytes.of((await _asked(names)).name),
          lost ?? () {},
        ),
      ],
    );
  }

  Future<bool> takesPresentKeys() async => (await _said()).form >= presentForm;

  Future<int> keptDays() async => (await _said()).keptDays;

  static Future<ServerNameResponse> _asked(ServerClient names) =>
      names.serverName(ServerNameRequest(), options: _unary());

  CallOptions unary() => _unary();

  CallOptions reading() =>
      CallOptions(metadata: _metadata, timeout: answerDeadline);

  CallOptions stream() => CallOptions(metadata: _metadata);

  Future<void> close() => _channel.shutdown();

  Future<void> cut() => _channel.terminate();

  static Future<T> retrying<T>(
    Future<T> Function() call, {
    bool Function(GrpcError error) worth = _worthAnotherTry,
  }) => _attempt(call, worth, 1, firstBackoff, Stopwatch()..start());

  static bool _worthAnotherTry(GrpcError error) => error.worthAnotherTry;

  static Future<T> _attempt<T>(
    Future<T> Function() call,
    bool Function(GrpcError error) worth,
    int attempt,
    Duration backoff,
    Stopwatch since,
  ) async {
    try {
      return await call();
    } on GrpcError catch (error) {
      if (attempt >= callAttempts ||
          since.elapsed >= lastTry ||
          !worth(error)) {
        rethrow;
      }
      await Future<void>.delayed(backoff);
      return _attempt(call, worth, attempt + 1, backoff * 2, since);
    }
  }

  static CallOptions _unary() =>
      CallOptions(metadata: _metadata, timeout: unaryDeadline);

  static const _metadata = {buildIdKey: buildId};
}
