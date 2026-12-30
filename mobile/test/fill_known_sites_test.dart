import "dart:io";

import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/fill/model/known_sites.dart";
import "package:ownsecret/fill/model/public_suffixes.dart";
import "package:ownsecret/fill/model/site.dart";

void main() {
  final listed = File(KnownSites.asset).readAsStringSync();
  final known = KnownSites.of(listed);
  final suffixes = PublicSuffixes.of(
    File(PublicSuffixes.asset).readAsStringSync(),
  );
  final services = listed
      .split("\n")
      .where((line) => line.isNotEmpty && !line.startsWith("#"))
      .map((line) => line.split(": "))
      .toList();

  test("every line is one registrable site and the names of that alone", () {
    expect(services.length, greaterThan(300));
    for (final [host, names] in services) {
      expect(Site.of(host)?.host, host);
      expect(suffixes.registrable(host), host, reason: host);
      for (final name in names.split(", ")) {
        expect(known.hostOf(name), host, reason: "$name is said twice");
      }
    }
    expect(known.hosts.length, services.length);
  });

  for (final (name, host) in const [
    ("AliExpress", "aliexpress.com"),
    ("ali express", "aliexpress.com"),
    ("Amazon (work)", "amazon.com"),
    ("Google 2", "google.com"),
    ("Gmail ann@example.org", "google.com"),
    ("My GitHub account", "github.com"),
    ("Яндекс личный", "yandex.ru"),
    ("בנק לאומי", "bankleumi.co.il"),
    ("Disney+", "disneyplus.com"),
    ("Router", null),
    ("Bank", null),
    ("Work", null),
    ("Google and Amazon", null),
    ("(github)", null),
    ("", null),
  ]) {
    test("$name is ${host ?? "no site"}", () {
      expect(known.hostOf(name), host);
    });
  }
}
