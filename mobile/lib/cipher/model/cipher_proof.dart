part of "cipher.dart";

extension CipherAccountKeyProof on Cipher {
  Bytes accountKeyProofMessage({
    required Bytes identityKey,
    required Bytes accountKey,
  }) {
    final parts = [identityKey.value, accountKey.value];
    return Bytes(
      identityKey.isFormerKey
          ? Tagged.formerly("account-key-proof", parts)
          : Tagged("account-key-proof", parts),
    );
  }

  Future<Bytes> accountKeyProofOf(AccountSecrets secrets, Bytes accountKey) =>
      signAsAccount(
        secrets,
        accountKeyProofMessage(
          identityKey: secrets.identity.signingKey,
          accountKey: accountKey,
        ),
      );

  Future<bool> provesAccountKey({
    required Bytes identityKey,
    required Bytes accountKey,
    required Bytes proof,
  }) async =>
      identityKey.isFormerKey == accountKey.isFormerKey &&
      await verifiesAs(
        identityKey,
        accountKeyProofMessage(
          identityKey: identityKey,
          accountKey: accountKey,
        ),
        proof,
      );
}
