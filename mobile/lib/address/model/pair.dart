import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/address/model/email_address.dart";
import "package:ownsecret/address/model/server_address.dart";

part "pair.freezed.dart";

@freezed
abstract class AddressPair with _$AddressPair {
  const factory AddressPair({
    required EmailAddress email,
    required ServerAddress server,
  }) = _AddressPair;
}

@freezed
sealed class PairResult with _$PairResult {
  const factory PairResult.paired(AddressPair pair) = Paired;

  const factory PairResult.refused(String reason) = PairRefused;

  factory PairResult.read(String email, String server) => switch ((
    EmailAddressResult.parse(email),
    ServerAddressResult.parse(server),
  )) {
    (EmailAddressRefused(:final problem), _) => PairResult.refused(
      problem.refusal,
    ),
    (_, ServerAddressRefused(:final problem)) => PairResult.refused(
      problem.refusal,
    ),
    (
      EmailAddressAccepted(:final address),
      ServerAddressAccepted(address: final host),
    ) =>
      PairResult.paired(AddressPair(email: address, server: host)),
  };
}
