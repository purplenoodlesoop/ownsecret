import "package:connectivity_plus/connectivity_plus.dart";

abstract interface class Network {
  Stream<void> get changed;
}

final class PlatformNetwork implements Network {
  const PlatformNetwork();

  static Stream<void> changes(Stream<List<ConnectivityResult>> ways) =>
      ways.skip(1).where((way) => !way.contains(ConnectivityResult.none));

  @override
  Stream<void> get changed =>
      PlatformNetwork.changes(Connectivity().onConnectivityChanged);
}
