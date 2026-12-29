import "dart:io";

import "package:flutter_test/flutter_test.dart";

import "fake/harness.dart";

void main() {
  Iterable<File> sources(String under) =>
      Directory(under)
          .listSync(recursive: true)
          .whereType<File>()
          .where((file) => file.path.endsWith(".dart"));

  Set<String> contractServices() {
    final named = RegExp(r"GrpcServiceName\('([^']+)'\)");
    return sources("lib/gen/ownsecret/v1")
        .where((file) => file.path.endsWith(".pbgrpc.dart"))
        .expand((file) => named.allMatches(file.readAsStringSync()))
        .map((match) => match.group(1)!)
        .toSet();
  }

  Iterable<File> appSources() =>
      sources("lib").where((file) => !file.path.startsWith("lib/gen/"));

  test("the fake answers every service the contract has", () async {
    final harness = await Harness.start();
    final contract = contractServices();
    expect(contract, isNotEmpty);
    for (final service in contract) {
      expect(harness.answers(service), isTrue, reason: service);
    }
    await harness.stop();
  });

  test("no fake of the server is reachable from the app", () {
    for (final source in appSources()) {
      final written = source.readAsStringSync();
      expect(written, isNot(contains("ServiceBase")), reason: source.path);
      final answering = RegExp(r"class (\w+) implements Vault")
          .allMatches(written)
          .map((match) => match.group(1));
      expect(answering, everyElement("GrpcVault"), reason: source.path);
    }
  });
}
