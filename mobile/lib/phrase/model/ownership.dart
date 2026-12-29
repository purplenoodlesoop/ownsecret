import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";

extension Ownership on Cipher {
  Future<AccountSecrets?> ownSecretsOf(
    RecoveryPhrase phrase,
    KeyMaterial held,
  ) async {
    final secrets = await accountSecretsOf(phrase);
    return secrets.own(held) ? secrets : null;
  }
}
