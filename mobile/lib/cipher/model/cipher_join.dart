part of "cipher.dart";

extension CipherJoining on Cipher {
  Future<Bytes> joinCommitmentOf(Bytes opening) =>
      _hashed(Tagged("join-commitment", [opening.value]));

  Bytes joinOffering({
    required String name,
    required Bytes sealingKey,
    required Bytes signingKey,
    required Bytes commitment,
  }) => Bytes(
    Tagged("join-offering", [
      Tagged.text(name),
      sealingKey.value,
      signingKey.value,
      commitment.value,
    ]),
  );

  Future<({Bytes seed, Bytes offer})> joinOfferOf({
    required Bytes accountSeed,
    required Bytes offering,
  }) async {
    final seed = await _derived(accountSeed, "join-offer", offering.value);
    return (seed: seed, offer: await sealingKeyOf(seed));
  }

  Bytes joinTranscript({
    required Bytes offering,
    required Bytes accountOffer,
    required Bytes opening,
  }) => Bytes(
    Tagged("join-transcript", [
      offering.value,
      accountOffer.value,
      opening.value,
    ]),
  );

  Future<Bytes> sealAcrossJoin({
    required Bytes sealingKey,
    required JoinReached reached,
    required Bytes secret,
  }) async {
    final agreed = await _encapsulated(sealingKey);
    if (agreed == null) {
      throw const UnsealableKey();
    }
    final box = await wrapWith(
      await _joinKey(reached, agreed.secret, agreed.sent),
      secret,
    );
    return Bytes.of([Cipher._form, ...agreed.sent.value, ...box.value]);
  }

  Future<Bytes?> openAcrossJoin({
    required Bytes sealingSeed,
    required JoinReached reached,
    required Bytes sealed,
  }) async {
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
            await _joinKey(reached, agreed.secret, sent),
          );
  }

  Future<Bytes> _joinKey(JoinReached reached, Bytes secret, Bytes sent) =>
      _derived(
        Bytes.of([...reached.agreed.value, ...secret.value]),
        "join-seal",
        Tagged("join-seal", [
          reached.transcript.value,
          reached.answer.value,
          sent.value,
        ]),
      );

  Bytes joinOfferingOf(NewDevice device, Bytes commitment) => joinOffering(
    name: device.name,
    sealingKey: Bytes.of(device.publicKey),
    signingKey: Bytes.of(device.signingKey),
    commitment: commitment,
  );

  Future<JoinReached?> askingSideOf({
    required Bytes offering,
    required Bytes accountOffer,
    required Bytes opening,
  }) async {
    final agreed = await _encapsulated(accountOffer);
    return agreed == null
        ? null
        : _reached(
            transcript: joinTranscript(
              offering: offering,
              accountOffer: accountOffer,
              opening: opening,
            ),
            answer: agreed.sent,
            agreed: agreed.secret,
          );
  }

  Future<Bytes> accountOfferOf(Bytes accountSeed, JoinRequest request) async =>
      (await joinOfferOf(
        accountSeed: accountSeed,
        offering: joinOfferingOf(
          request.device,
          Bytes.of(request.joinCommitment),
        ),
      )).offer;

  Future<JoinReached?> accountSideOf(
    Bytes accountSeed,
    JoinRequest request,
  ) async {
    final commitment = Bytes.of(request.joinCommitment);
    final opening = Bytes.of(request.joinOpening);
    if (opening.length != Cipher.openingLength ||
        await joinCommitmentOf(opening) != commitment) {
      return null;
    }
    final offering = joinOfferingOf(request.device, commitment);
    final offer = await joinOfferOf(
      accountSeed: accountSeed,
      offering: offering,
    );
    final answer = Bytes.of(request.joinAnswer);
    final agreed = await _decapsulated(offer.seed, answer);
    return agreed == null
        ? null
        : _reached(
            transcript: joinTranscript(
              offering: offering,
              accountOffer: offer.offer,
              opening: opening,
            ),
            answer: answer,
            agreed: agreed.secret,
          );
  }

  Future<JoinReached> _reached({
    required Bytes transcript,
    required Bytes answer,
    required Bytes agreed,
  }) async => JoinReached(
    transcript: transcript,
    answer: answer,
    agreed: agreed,
    code: await digitsOf(transcript),
  );
}
