import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";

part "identified.freezed.dart";

@freezed
abstract class Identified with _$Identified {
  const factory Identified({required Bytes classical, Bytes? fingerprint}) =
      _Identified;

  const Identified._();

  bool get isFormer => fingerprint == null;

  bool admits(Identified shown) => isFormer
      ? classical == shown.classical
      : fingerprint == shown.fingerprint;

  Bytes get inDigits => fingerprint ?? classical;
}
