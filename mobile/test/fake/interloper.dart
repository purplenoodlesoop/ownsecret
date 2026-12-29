import "dart:math";

import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";

final class Interloper {
  const Interloper({
    required this.target,
    required this.identityKey,
    required this.seed,
    required this.accountKey,
    required this.proof,
    required this.ownerKey,
    required this.opening,
    required this.commitment,
    required this.answer,
  });

  final String target;

  final Bytes identityKey;

  final Bytes seed;

  final Bytes accountKey;

  final Bytes proof;

  final Bytes ownerKey;

  final Bytes opening;

  final Bytes commitment;

  final Bytes answer;

  static Future<Interloper> against(String email, Cipher keys) async {
    final posing = await keys.accountSecretsOf(
      RecoveryPhrase.mint(Random(404)),
    );
    final owner = await keys.accountSecretsOf(RecoveryPhrase.mint(Random(405)));
    final seed = keys.mintKey();
    final accountKey = await keys.sealingKeyOf(seed);
    final opening = keys.mintOpening();
    return Interloper(
      target: email.toLowerCase(),
      identityKey: posing.identity.signingKey,
      seed: seed,
      accountKey: accountKey,
      proof: await keys.accountKeyProofOf(posing, accountKey),
      ownerKey: owner.identity.signingKey,
      opening: opening,
      commitment: await keys.shareCommitmentOf(opening, formerly: false),
      answer: keys.mintAnswer(),
    );
  }

  bool aims(String email) => email.toLowerCase() == target;

  Future<List<int>> resealed(
    Cipher keys,
    List<int> sealed,
    List<int> sealingKey,
    Purpose purpose,
  ) async {
    final opened = await keys.openSealed(seed, Bytes.of(sealed), purpose);
    return opened == null
        ? sealed
        : (await keys.sealTo(Bytes.of(sealingKey), opened, purpose)).value;
  }
}
