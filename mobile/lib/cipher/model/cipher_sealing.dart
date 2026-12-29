part of "cipher.dart";

extension CipherSealing on Cipher {
  Future<Bytes> sealTo(Bytes sealingKey, Bytes secret, Purpose purpose) async {
    final agreed = await _encapsulated(sealingKey);
    if (agreed == null) {
      throw const UnsealableKey();
    }
    final box = await wrapWith(
      await _sealKey(agreed.secret, sealingKey, agreed.sent, purpose),
      secret,
    );
    return Bytes.of([Cipher._form, ...agreed.sent.value, ...box.value]);
  }

  Future<Bytes?> openSealed(
    Bytes sealingSeed,
    Bytes sealed,
    Purpose purpose,
  ) async {
    if (!Cipher.isPresentlySealed(sealed)) {
      return null;
    }
    const boxAt = 1 + KeyLength.encapsulation;
    final sent = sealed.from(1, boxAt);
    final agreed = await _decapsulated(sealingSeed, sent);
    return agreed == null
        ? null
        : _open(
            sealed.from(boxAt),
            await _sealKey(agreed.secret, agreed.public, sent, purpose),
          );
  }

  Future<Bytes> _sealKey(
    Bytes secret,
    Bytes sealingKey,
    Bytes sent,
    Purpose purpose,
  ) => _derived(
    secret,
    "seal",
    Tagged(purpose.label, [purpose.context, sealingKey.value, sent.value]),
  );

  Future<Bytes> wrapWith(Bytes key, Bytes secret, {Bytes? boundTo}) async {
    final box = await Cipher._aead.encrypt(
      secret.value,
      secretKey: SecretKey(key.value),
      aad: boundTo?.value ?? const <int>[],
    );
    return Bytes(box.concatenation());
  }

  Future<Bytes?> unwrapWith(Bytes key, Bytes wrapped, {Bytes? boundTo}) =>
      _open(wrapped, key, boundTo);

  Future<Bytes> sealEntry(
    Bytes entryKey,
    EntryContent content, {
    Bytes? boundTo,
  }) => wrapWith(entryKey, Bytes.of(content.plain), boundTo: boundTo);

  Future<EntryContent?> openEntry(
    Bytes entryKey,
    Bytes sealed, {
    Bytes? boundTo,
  }) async {
    final opened = await unwrapWith(entryKey, sealed, boundTo: boundTo);
    if (opened == null) {
      return null;
    }
    final decoded = jsonDecode(utf8.decode(opened.value));
    return decoded is Map<String, Object?>
        ? EntryContent.fromJson(decoded)
        : null;
  }
}
