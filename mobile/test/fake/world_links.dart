import "package:fixnum/fixnum.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";

import "held.dart";
import "world.dart";

extension WorldLinks on World {
  List<Link> linksOf(Owned held) => [
    for (final row in links.entries)
      if (row.value.owned == held)
        Link(
          linkId: row.key,
          madeAtMillis: Int64(row.value.madeAt),
          sealedSecret: row.value.sealedSecret,
        ),
  ];

  void resealLinks(Owned held, Iterable<SealedLinkKey> keys) {
    for (final key in keys) {
      final row = links[key.linkId];
      if (row != null && row.owned == held) {
        links[key.linkId] = row.resealed(sealedEntryKey: key.sealedEntryKey);
      }
    }
  }

  void reholdLinks(String email, Iterable<Link> held) {
    for (final link in held) {
      final row = links[link.linkId];
      if (row != null && row.owned.$1 == email) {
        links[link.linkId] = row.resealed(sealedSecret: link.sealedSecret);
      }
    }
  }

  void forgetLinks(Owned held) =>
      links.removeWhere((_, row) => row.owned == held);
}
