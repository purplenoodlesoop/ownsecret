import "dart:io";

import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/fill/model/public_suffixes.dart";
import "package:ownsecret/fill/model/site.dart";

import "fake/vectors.dart";

void main() {
  final suffixes = PublicSuffixes.of(
    File(PublicSuffixes.asset).readAsStringSync(),
  );

  for (final [written, expected] in "fill-domains.txt".vectors) {
    test("the registrable domain of $written is $expected", () {
      final host = Site.of("https://$written")!.host;
      final numeric = host.split(".").last.contains(RegExp(r"^\d+$"));
      expect((numeric ? null : suffixes.registrable(host)) ?? "-", expected);
    });
  }

  for (final [kind, address, page, expected] in "fill-sites.txt".vectors) {
    test("$kind $address on $page: $expected", () {
      final site = Site.of(address, exact: kind == "exact");
      final host = Site.hostOfPage(page);
      final offered =
          site != null && host != null && site.covers(host, suffixes);
      expect(offered ? "yes" : "no", expected);
    });
  }
}
