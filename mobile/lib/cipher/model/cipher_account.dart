part of "cipher.dart";

extension CipherAccount on Cipher {
  Future<Bytes> accountKeyOf(KeyMaterial material) => material.isFormer
      ? formerKeyOf(material.seed)
      : sealingKeyOf(material.seed);

  Future<Bytes> keepOwn(
    KeyMaterial material,
    Bytes secret,
    Purpose purpose,
  ) async {
    if (material.isFormer) {
      return sealFormerly(await accountKeyOf(material), secret);
    }
    final kept = await wrapWith(
      await _ownKeyOf(material),
      secret,
      boundTo: _ownBinding(purpose),
    );
    return Bytes.of([Cipher._ownForm, ...kept.value]);
  }

  Future<Bytes?> openOwn(
    KeyMaterial material,
    Bytes kept,
    Purpose purpose,
  ) async {
    if (material.isFormer) {
      return openFormerly(material.seed, kept);
    }
    return Cipher.isPresentlyKept(kept)
        ? unwrapWith(
            await _ownKeyOf(material),
            kept.from(1),
            boundTo: _ownBinding(purpose),
          )
        : null;
  }

  Future<Bytes> _ownKeyOf(KeyMaterial material) =>
      _derived(material.seed, "own", Uint8List(0));

  Bytes _ownBinding(Purpose purpose) =>
      Bytes(Tagged(purpose.label, [purpose.context]));

  Future<Bytes> keepEntryKey(
    KeyMaterial material,
    EntryKey entryKey,
    String entryId,
  ) => keepOwn(
    material,
    material.isFormer ? entryKey.key : entryKey.encoded,
    Purpose.entryKey(entryId),
  );

  Future<EntryKey?> openOwnEntryKey(
    KeyMaterial material,
    Bytes kept,
    String entryId,
  ) async {
    final opened = await openOwn(material, kept, Purpose.entryKey(entryId));
    return !material.isFormer
        ? EntryKey.decode(opened)
        : opened == null
        ? null
        : EntryKey(opened, isFormer: true);
  }

  Future<Bytes?> openFromOthers(
    KeyMaterial material,
    Bytes sealed,
    Purpose purpose,
  ) => material.isFormer
      ? openFormerly(material.seed, sealed)
      : openSealed(material.seed, sealed, purpose);

  EntryKey mintEntryKey(KeyMaterial material) =>
      EntryKey(mintKey(), isFormer: material.isFormer);

  Future<Bytes> sealEntryKey(
    Bytes accountKey,
    EntryKey entryKey,
    String entryId,
  ) => _sealForEntry(
    accountKey,
    entryKey,
    Purpose.entryKey(entryId),
    formerly: entryKey.key,
    presently: entryKey.encoded,
  );

  Future<Bytes> sealEntryName(
    Bytes accountKey,
    EntryKey entryKey,
    String entryId,
    String name,
  ) {
    final plain = Bytes.of(utf8.encode(name));
    return _sealForEntry(
      accountKey,
      entryKey,
      Purpose.entryName(entryId),
      formerly: plain,
      presently: plain,
    );
  }

  Future<Bytes> _sealForEntry(
    Bytes accountKey,
    EntryKey entryKey,
    Purpose purpose, {
    required Bytes formerly,
    required Bytes presently,
  }) => switch ((accountKey.isFormerKey, entryKey.isFormer)) {
    (false, _) => sealTo(accountKey, presently, purpose),
    (true, true) => sealFormerly(accountKey, formerly),
    (true, false) => throw const NotMoved(),
  };

  Future<EntryKey?> openEntryKey(
    Bytes seed,
    Bytes sealed,
    String entryId, {
    required bool formerly,
  }) async {
    if (!formerly) {
      return EntryKey.decode(
        await openSealed(seed, sealed, Purpose.entryKey(entryId)),
      );
    }
    final opened = await openFormerly(seed, sealed);
    return opened == null ? null : EntryKey(opened, isFormer: true);
  }

  Bytes entrySealBinding({
    required String accountId,
    required String entryId,
    required int version,
    required bool formerly,
  }) {
    final parts = [
      Tagged.text(accountId),
      Tagged.text(entryId),
      Tagged.eight(version),
    ];
    return Bytes(
      formerly
          ? Tagged.formerly("entry-seal", parts)
          : Tagged("entry-seal", parts),
    );
  }

  Bytes exportBinding(String entryId) =>
      Bytes(Tagged("export-seal", [Tagged.text(entryId)]));

  Future<Bytes> vouchOf(
    Bytes accountSeed, {
    required Bytes signingKey,
    required Bytes sealingKey,
  }) async => Bytes.of(
    (await Cipher._authentication.calculateMac(
      Tagged("device", [signingKey.value, sealingKey.value]),
      secretKey: SecretKey(
        (await _derived(accountSeed, "vouch", Uint8List(0))).value,
      ),
    )).bytes,
  );

  Future<bool> knows(Bytes accountSeed, Device device) async {
    final sealingKey = device.carriedKey;
    return sealingKey.length == KeyLength.sealing &&
        await vouchOf(
              accountSeed,
              signingKey: Bytes.of(device.signingKey),
              sealingKey: sealingKey,
            ) ==
            Bytes.of(device.vouch);
  }
}

extension CarriedKey on Device {
  Bytes get carriedKey => Bytes.of(renewedKey.isEmpty ? publicKey : renewedKey);
}
