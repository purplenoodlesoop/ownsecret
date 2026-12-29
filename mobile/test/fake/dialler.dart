import "package:grpc/grpc_connection_interface.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/store/client.dart";

final class FakeDialler implements Dialler {
  const FakeDialler(this._channel, [this._elsewhere = const {}]);

  final ClientChannelBase Function() _channel;

  final Map<String, ClientChannelBase Function()> _elsewhere;

  @override
  OwnSecretClient dial(ServerAddress server) => OwnSecretClient(
    server: server,
    channel: (_elsewhere[server.text] ?? _channel)(),
  );
}
