import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/transfer/model/keepass_database.dart";

part "keepass_asked.freezed.dart";

@freezed
abstract class KeepassAsked with _$KeepassAsked {
  const factory KeepassAsked({
    required KeepassKind kind,
    required List<int> bytes,
    required String password,
    required DateTime now,
  }) = _KeepassAsked;
}
