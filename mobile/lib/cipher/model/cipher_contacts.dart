part of "cipher.dart";

extension CipherContacts on Cipher {
  Future<Bytes> contactsKeyOf(KeyMaterial material) => material.isFormer
      ? _formerlyDerived(
          material.seed,
          nonce: Tagged.text("${Tagged.formerDomain}contacts"),
          info: Tagged.text("${Tagged.formerDomain}contacts"),
        )
      : _derived(material.seed, "contacts", Uint8List(0));

  Bytes contactsBinding(
    KeyMaterial material, {
    required String accountId,
    required int version,
  }) {
    final parts = [Tagged.text(accountId), Tagged.eight(version)];
    return Bytes(
      material.isFormer
          ? Tagged.formerly("contacts", parts)
          : Tagged("contacts", parts),
    );
  }
}
