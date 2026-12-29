import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";

part "passkeys.freezed.dart";

enum PasskeyRefusal {
  none(
    "This browser offers no passkey, and OwnSecret keeps its keys here "
    "behind one. Use a browser that offers passkeys.",
  ),
  noSecret(
    "This browser's passkeys cannot give back the secret OwnSecret keeps its "
    "keys under. Use a browser whose passkeys can.",
  ),
  declined("No passkey was made, so nothing was kept here.");

  const PasskeyRefusal(this.reason);

  final String reason;
}

@freezed
sealed class Enrolment with _$Enrolment {
  const factory Enrolment.made({
    required Bytes credential,
    required Bytes secret,
  }) = EnrolmentMade;

  const factory Enrolment.refused(PasskeyRefusal refusal) = EnrolmentRefused;
}

abstract interface class Passkeys {
  Future<Enrolment> enrol({required Bytes salt, required String named});

  Future<Bytes?> secret({required Bytes credential, required Bytes salt});
}

abstract interface class Shelf {
  Future<String?> read();

  Future<void> write(String kept);

  Future<void> clear();

  Future<void> persist();
}
