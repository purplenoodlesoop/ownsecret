import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/address/model/email_address.dart";
import "package:ownsecret/address/model/pair.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/join_reached.dart";
import "package:ownsecret/cipher/model/keys.dart";

part "joining.freezed.dart";

@freezed
sealed class Joining with _$Joining {
  static const lasts = Duration(minutes: 5, seconds: 30);

  const factory Joining.idle() = JoiningIdle;

  const factory Joining.asking() = JoiningAsking;

  const factory Joining.waiting({
    required String joinRequestId,
    required ServerAddress server,
    required EmailAddress email,
    required DeviceSecrets device,
    required Bytes opening,
    required Bytes offering,
    JoinReached? reached,
  }) = JoiningWaiting;
}

extension JoiningReaching on JoiningWaiting {
  JoiningWaiting reaching(JoinReached said) => JoiningWaiting(
    joinRequestId: joinRequestId,
    server: server,
    email: email,
    device: device,
    opening: opening,
    offering: offering,
    reached: said,
  );
}

@freezed
sealed class JoinStep with _$JoinStep {
  const factory JoinStep.asked(AddressPair pair) = JoinAsked;

  const factory JoinStep.gaveUp() = JoinGaveUp;
}
