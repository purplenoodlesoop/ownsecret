import "package:caffeine/caffeine.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/client/model/client.dart";

abstract interface class Dialler {
  OwnSecretClient dial(ServerAddress server);
}

final class PlatformDialler implements Dialler {
  const PlatformDialler();

  @override
  OwnSecretClient dial(ServerAddress server) => OwnSecretClient(server: server);
}

final dialler = Store<Dialler>.accum((_) => const PlatformDialler());
