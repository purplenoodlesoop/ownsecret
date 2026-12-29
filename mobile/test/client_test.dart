import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/client/store/connection.dart";

import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/steps.dart";

void main() {
  test("a server redialled is dialled afresh for the next call", () async {
    final harness = await Harness.start();
    final ann = await harness.holderOn("ann@example.org");
    final scope = ann.device.scope;
    final first = scope.read(connection)!.dialled;
    serverRedialled(scope, first);
    final next = await scope.until<Connection?, Connection>(
      connection,
      where: (held) => !identical(held.dialled, first),
    );
    serverRedialled(scope, first);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(scope.read(connection)!.dialled, same(next.dialled));
    await harness.stop();
  });
}
