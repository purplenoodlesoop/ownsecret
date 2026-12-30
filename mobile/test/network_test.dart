import "package:connectivity_plus/connectivity_plus.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/network.dart";

void main() {
  test("another way to the network is a change, and none is not", () async {
    const wifi = [ConnectivityResult.wifi];
    const none = [ConnectivityResult.none];
    const tunnel = [ConnectivityResult.wifi, ConnectivityResult.vpn];
    Future<int> changes(List<List<ConnectivityResult>> ways) =>
        PlatformNetwork.changes(Stream.fromIterable(ways)).length;
    expect(await changes([wifi]), 0);
    expect(await changes([wifi, none]), 0);
    expect(await changes([wifi, none, wifi]), 1);
    expect(await changes([wifi, tunnel, wifi]), 2);
  });
}
