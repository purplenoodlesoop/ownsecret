import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/session/model/session.dart";

part "kept.freezed.dart";

@freezed
sealed class Kept with _$Kept {
  const factory Kept.read(Session held) = KeptRead;

  const factory Kept.refused() = KeptRefused;
}
