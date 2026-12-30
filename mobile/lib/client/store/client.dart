import "package:caffeine/caffeine.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/app/foregrounds.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/steady_channel.dart"
    if (dart.library.js_interop) "package:ownsecret/client/model/steady_channel_browser.dart";

abstract interface class Dialler {
  OwnSecretClient dial(ServerAddress server);
}

final class PlatformDialler implements Dialler {
  const PlatformDialler(this.foregrounds);

  final Foregrounds foregrounds;

  @override
  OwnSecretClient dial(ServerAddress server) {
    final url = server.url;
    return OwnSecretClient(
      server: server,
      channel: SteadyChannel(
        host: url.host,
        port: url.hasPort ? url.port : 443,
        foregrounds: foregrounds,
      ),
    );
  }
}

final dialler = Store<Dialler>.accum(
  (ctx) => PlatformDialler(ctx.read(foregrounds)),
);
