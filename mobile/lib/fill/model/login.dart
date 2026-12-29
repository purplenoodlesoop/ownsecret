import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/fill/model/site.dart";

part "login.freezed.dart";
part "login.g.dart";

@Freezed(toStringOverride: false)
abstract class Login with _$Login {
  const factory Login({
    required String id,
    required String name,
    required String username,
    required String password,
    required IList<Site> sites,
  }) = _Login;

  factory Login.fromJson(Map<String, Object?> json) => _$LoginFromJson(json);
}
