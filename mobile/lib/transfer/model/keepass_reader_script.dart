import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/transfer/model/imported.dart";
import "package:ownsecret/transfer/model/keepass_asked.dart";
import "package:ownsecret/transfer/model/keepass_unreadable.dart";

final class KeepassReader {
  const KeepassReader();

  Future<IList<Imported>> read(KeepassAsked asked) async =>
      throw const KeepassUnreadable(KeepassUnreadable.notInThisBrowser);
}
