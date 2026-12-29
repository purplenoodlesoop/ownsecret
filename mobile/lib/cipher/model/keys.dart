import "dart:typed_data";

import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/tagged.dart";
import "package:ownsecret/lattice/model/lattice.dart";

part "keys.freezed.dart";

abstract final class KeyLength {
  static const former = 32;

  static const signing = former + Lattice.signingKeyLength;

  static const sealing = former + Lattice.kemKeyLength;

  static const formerSignature = 64;

  static const signature = formerSignature + Lattice.signatureLength;

  static const encapsulation = former + Lattice.ciphertextLength;
}

extension KeyForm on Bytes {
  bool get isFormerKey => length == KeyLength.former;

  Bytes from(int start, [int? end]) =>
      Bytes(Uint8List.sublistView(value, start, end));

  Bytes get classical => from(0, KeyLength.former);

  Bytes get lattice => from(KeyLength.former);
}

@freezed
abstract class AccountIdentity with _$AccountIdentity {
  const factory AccountIdentity({
    required Bytes signingKey,
    required Bytes sealingKey,
  }) = _AccountIdentity;

  const AccountIdentity._();

  bool get isFormer => signingKey.isFormerKey;
}

@freezed
abstract class SigningSeeds with _$SigningSeeds {
  const factory SigningSeeds({
    required Bytes classical,
    required Bytes lattice,
  }) = _SigningSeeds;
}

@freezed
abstract class FormerSecrets with _$FormerSecrets {
  const factory FormerSecrets({
    required Bytes sealingSeed,
    required AccountIdentity identity,
  }) = _FormerSecrets;
}

@freezed
abstract class AccountSecrets with _$AccountSecrets {
  const factory AccountSecrets({
    required SigningSeeds signing,
    required Bytes sealingSeed,
    required AccountIdentity identity,
    required FormerSecrets former,
  }) = _AccountSecrets;

  const AccountSecrets._();

  bool own(KeyMaterial held) =>
      held.recovery == (held.isFormer ? former.identity : identity);
}

@freezed
abstract class DeviceSecrets with _$DeviceSecrets {
  const factory DeviceSecrets({
    required Bytes signingSeed,
    required Bytes signingKey,
    Bytes? sealingSeed,
    Bytes? sealingKey,
    Bytes? formerSealingSeed,
  }) = _DeviceSecrets;
}

@freezed
abstract class EntryKey with _$EntryKey {
  const factory EntryKey(Bytes key, {@Default(false) bool isFormer}) =
      _EntryKey;

  const EntryKey._();

  static const _formerly = 1;

  static const _presently = 2;

  static const length = KeyMaterial.keyLength + 1;

  Bytes get encoded =>
      Bytes.of([if (isFormer) _formerly else _presently, ...key.value]);

  static EntryKey? decode(Bytes? opened) => switch (opened?.value) {
    [_formerly, ...] when opened?.length == length => EntryKey(
      opened!.from(1),
      isFormer: true,
    ),
    [_presently, ...] when opened?.length == length => EntryKey(
      opened!.from(1),
    ),
    _ => null,
  };
}

@freezed
abstract class KeyMaterial with _$KeyMaterial {
  const factory KeyMaterial({
    required Bytes seed,
    required AccountIdentity recovery,
    required int count,
    required Bytes proof,
    Bytes? formerSeed,
  }) = _KeyMaterial;

  const KeyMaterial._();

  static const keyLength = 32;

  static const countLength = 8;

  static const formerLength =
      keyLength * 3 + countLength + KeyLength.formerSignature;

  static const length =
      1 +
      keyLength * 2 +
      countLength +
      KeyLength.signing +
      KeyLength.sealing +
      KeyLength.signature;

  static const firstCount = 1;

  static const _form = 2;

  bool get isFormer => recovery.isFormer;

  Bytes get encoded => isFormer
      ? Bytes.of([
          ...seed.value,
          ...recovery.signingKey.value,
          ...recovery.sealingKey.value,
          ...Tagged.eight(count),
          ...proof.value,
        ])
      : Bytes.of([
          _form,
          ...seed.value,
          ...Tagged.eight(count),
          ...recovery.signingKey.value,
          ...recovery.sealingKey.value,
          ...(formerSeed ?? noSeed).value,
          ...proof.value,
        ]);

  static final noSeed = Bytes(Uint8List(keyLength));

  bool isAfter(KeyMaterial held) => count > held.count;

  static KeyMaterial? decode(Bytes held) => switch (held.length) {
    formerLength => KeyMaterial._formerly(held),
    length when held.value.first == _form => KeyMaterial._presently(held),
    _ => null,
  };

  factory KeyMaterial._formerly(Bytes held) {
    const signingAt = keyLength;
    const sealingAt = keyLength * 2;
    const countAt = keyLength * 3;
    const proofAt = countAt + countLength;
    return KeyMaterial(
      seed: held.from(0, signingAt),
      recovery: AccountIdentity(
        signingKey: held.from(signingAt, sealingAt),
        sealingKey: held.from(sealingAt, countAt),
      ),
      count: Tagged.eightRead(held.from(countAt, proofAt).value),
      proof: held.from(proofAt),
    );
  }

  factory KeyMaterial._presently(Bytes held) {
    const seedAt = 1;
    const countAt = seedAt + keyLength;
    const signingAt = countAt + countLength;
    const sealingAt = signingAt + KeyLength.signing;
    const formerAt = sealingAt + KeyLength.sealing;
    const proofAt = formerAt + keyLength;
    final former = held.from(formerAt, proofAt);
    return KeyMaterial(
      seed: held.from(seedAt, countAt),
      recovery: AccountIdentity(
        signingKey: held.from(signingAt, sealingAt),
        sealingKey: held.from(sealingAt, formerAt),
      ),
      count: Tagged.eightRead(held.from(countAt, signingAt).value),
      proof: held.from(proofAt),
      formerSeed: former == noSeed ? null : former,
    );
  }
}
