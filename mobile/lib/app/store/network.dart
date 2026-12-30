import "package:caffeine/caffeine.dart";
import "package:ownsecret/app/network.dart";

final network = Store<Network>.accum((_) => const PlatformNetwork());
