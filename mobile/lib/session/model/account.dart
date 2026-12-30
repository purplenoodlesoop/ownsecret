import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/address/model/email_address.dart";
import "package:ownsecret/address/model/server_address.dart";

part "account.freezed.dart";
part "account.g.dart";

@freezed
abstract class Account with _$Account {
  const factory Account({
    required ServerAddress server,
    required String accountId,
    required String deviceId,
    required EmailAddress email,
    @JsonKey(name: "links", includeIfNull: false) ServerAddress? unsettled,
  }) = _Account;

  const Account._();

  ServerAddress get linksOpenAt => unsettled ?? server;

  Account settledAt(ServerAddress address) =>
      copyWith(server: address, unsettled: null);

  factory Account.fromJson(Map<String, Object?> json) =>
      _$AccountFromJson(json);
}
