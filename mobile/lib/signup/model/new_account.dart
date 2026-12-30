import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/address/model/pair.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/gen/ownsecret/v1/account.pb.dart";

part "new_account.freezed.dart";

@freezed
abstract class NewAccount with _$NewAccount {
  const factory NewAccount({
    required AddressPair pair,
    required CreateAccountRequest request,
    required DeviceSecrets device,
    required KeyMaterial material,
  }) = _NewAccount;
}
