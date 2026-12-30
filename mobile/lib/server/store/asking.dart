import "package:caffeine/caffeine.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/client.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/server.pb.dart";
import "package:ownsecret/session/model/session.dart";

extension AskingAt on StateSource {
  Future<String> deviceAt(ServerAddress server, SessionSignedIn held) =>
      _at(server, (client) async {
        final proven = client.provenBy(KeyProver.of(read(cipher), held.device));
        return (await proven.devices.listDevices(
          ListDevicesRequest(),
          options: proven.unary(),
        )).currentDeviceId;
      });

  Future<Bytes> nameAt(ServerAddress server) => _at(
    server,
    (client) async => Bytes.of(
      (await client.names.serverName(
        ServerNameRequest(),
        options: client.unary(),
      )).name,
    ),
  );

  Future<T> _at<T>(
    ServerAddress server,
    Future<T> Function(OwnSecretClient client) ask,
  ) async {
    final client = read(dialler).dial(server);
    try {
      return await OwnSecretClient.retrying(() => ask(client));
    } finally {
      await client.close();
    }
  }
}
