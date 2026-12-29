import "dart:convert";
import "dart:typed_data";

import "package:cryptography_plus/cryptography_plus.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/identified.dart";
import "package:ownsecret/cipher/model/join_reached.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/cipher/model/tagged.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart"
    show Device, JoinRequest, NewDevice;
import "package:ownsecret/lattice/model/lattice.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";

part "cipher.freezed.dart";
part "cipher_account.dart";
part "cipher_contacts.dart";
part "cipher_former.dart";
part "cipher_join.dart";
part "cipher_proof.dart";
part "cipher_sealing.dart";
part "cipher_share.dart";
part "cipher_signing.dart";

@freezed
abstract class UnsealableKey with _$UnsealableKey implements Exception {
  const factory UnsealableKey() = _UnsealableKey;

  static const reason =
      "The server named a key nothing can be sealed to. Nothing was sent.";
}

@freezed
abstract class NotMoved with _$NotMoved implements Exception {
  const factory NotMoved() = _NotMoved;

  static const reason =
      "That user's account still has keys of the former form. They have to "
      "update OwnSecret and give their twelve words once. Nothing was sent.";
}

typedef Agreed = ({Bytes secret, Bytes sent});

final class Cipher {
  const Cipher(this._lattice);

  static const keyLength = 32;

  static const codeDigits = 6;

  static const openingLength = 32;

  static const nonceLength = 16;

  final Lattice _lattice;

  static final _exchange = X25519();
  static final _signing = Ed25519();
  static final _aead = Xchacha20.poly1305Aead();
  static final _digest = Sha256();
  static final _authentication = Hmac.sha256();

  static const _nonceLength = 24;
  static const _macLength = 16;
  static const _form = 2;
  static const _ownForm = 3;

  static int wrappedLength(int plainLength) =>
      _nonceLength + plainLength + _macLength;

  static int sealedLength(int plainLength) =>
      1 + KeyLength.encapsulation + wrappedLength(plainLength);

  static bool isPresentlySealed(Bytes sealed) =>
      sealed.length >= sealedLength(0) && sealed.value.first == _form;

  static bool isPresentlyKept(Bytes kept) =>
      (kept.length == 1 + wrappedLength(keyLength) ||
          kept.length == 1 + wrappedLength(EntryKey.length)) &&
      kept.value.first == _ownForm;

  Future<AccountSecrets> accountSecretsOf(RecoveryPhrase phrase) async {
    final words = Bytes.of(utf8.encode(phrase.text));
    final signing = SigningSeeds(
      classical: await _formerSeed(words, "recovery-signing"),
      lattice: await _derived(words, "phrase", Tagged.text("signing")),
    );
    final sealingSeed = await _derived(words, "phrase", Tagged.text("sealing"));
    final classicalKey = await signingKeyOf(signing.classical);
    final formerSealingSeed = await _formerSeed(words, "recovery-sealing");
    return AccountSecrets(
      signing: signing,
      sealingSeed: sealingSeed,
      identity: AccountIdentity(
        signingKey: Bytes.of([
          ...classicalKey.value,
          ...(await _lattice.signingKeyOf(signing.lattice)).value,
        ]),
        sealingKey: await sealingKeyOf(sealingSeed),
      ),
      former: FormerSecrets(
        sealingSeed: formerSealingSeed,
        identity: AccountIdentity(
          signingKey: classicalKey,
          sealingKey: await formerKeyOf(formerSealingSeed),
        ),
      ),
    );
  }

  Future<DeviceSecrets> mintDeviceSecrets() =>
      deviceSecretsOf(sealingSeed: mintKey(), signingSeed: mintKey());

  Future<DeviceSecrets> deviceSecretsOf({
    required Bytes signingSeed,
    Bytes? sealingSeed,
    Bytes? formerSealingSeed,
  }) async => DeviceSecrets(
    signingSeed: signingSeed,
    signingKey: await signingKeyOf(signingSeed),
    sealingSeed: sealingSeed,
    sealingKey: sealingSeed == null ? null : await sealingKeyOf(sealingSeed),
    formerSealingSeed: formerSealingSeed,
  );

  Future<Bytes> signingKeyOf(Bytes signingSeed) async =>
      _publicBytes(await _signing.newKeyPairFromSeed(signingSeed.value));

  Future<Bytes> sealingKeyOf(Bytes sealingSeed) async =>
      (await _sealingPair(sealingSeed)).public;

  Bytes mintKey() => Bytes.of(SecretKeyData.random(length: keyLength).bytes);

  Bytes mintOpening() =>
      Bytes.of(SecretKeyData.random(length: openingLength).bytes);

  Future<String> digitsOf(Bytes transcript) async {
    final hashed = await _digest.hash(transcript.value);
    final number = hashed.bytes
        .take(4)
        .fold<int>(0, (held, byte) => held * 256 + byte)
        .toString();
    return (number.length <= codeDigits
            ? number
            : number.substring(number.length - codeDigits))
        .padLeft(codeDigits, "0");
  }

  Future<Bytes> _derived(
    Bytes secret,
    String label,
    Uint8List info, {
    int length = keyLength,
  }) async => Bytes.of(
    (await Hkdf(hmac: Hmac.sha512(), outputLength: length).deriveKey(
      secretKey: SecretKey(secret.value),
      nonce: utf8.encode("${Tagged.domain}$label"),
      info: info,
    )).bytes,
  );

  Future<({KeyPair classical, Bytes latticeSeed, Bytes public})> _sealingPair(
    Bytes seed,
  ) async {
    final both = await _derived(
      seed,
      "sealing-key",
      Uint8List(0),
      length: KeyLength.former + Lattice.kemSeedLength,
    );
    final classical = await _exchange.newKeyPairFromSeed(both.classical.value);
    return (
      classical: classical,
      latticeSeed: both.lattice,
      public: Bytes.of([
        ...(await _publicBytes(classical)).value,
        ...(await _lattice.kemKeyOf(both.lattice)).value,
      ]),
    );
  }

  Future<Agreed?> _encapsulated(Bytes sealingKey) async {
    if (sealingKey.length != KeyLength.sealing) {
      return null;
    }
    final ephemeral = await _exchange.newKeyPair();
    final classical = await _agreed(
      keyPair: ephemeral,
      remote: sealingKey.classical,
    );
    final lattice = await _lattice.encapsulated(sealingKey.lattice);
    return classical == null || lattice == null
        ? null
        : (
            secret: Bytes.of([...classical.value, ...lattice.secret.value]),
            sent: Bytes.of([
              ...(await _publicBytes(ephemeral)).value,
              ...lattice.ciphertext.value,
            ]),
          );
  }

  Future<({Bytes secret, Bytes public})?> _decapsulated(
    Bytes seed,
    Bytes sent,
  ) async {
    if (sent.length != KeyLength.encapsulation) {
      return null;
    }
    final pair = await _sealingPair(seed);
    final classical = await _agreed(
      keyPair: pair.classical,
      remote: sent.classical,
    );
    final lattice = await _lattice.decapsulated(pair.latticeSeed, sent.lattice);
    return classical == null || lattice == null
        ? null
        : (
            secret: Bytes.of([...classical.value, ...lattice.value]),
            public: pair.public,
          );
  }

  Future<Bytes> _publicBytes(KeyPair pair) async {
    final public = await pair.extractPublicKey();
    return Bytes.of((public as SimplePublicKey).bytes);
  }

  Future<Bytes?> _agreed({
    required KeyPair keyPair,
    required Bytes remote,
  }) async {
    final shared = await _exchange.sharedSecretKey(
      keyPair: keyPair,
      remotePublicKey: SimplePublicKey(remote.value, type: KeyPairType.x25519),
    );
    final bytes = await shared.extractBytes();
    return bytes.every((byte) => byte == 0) ? null : Bytes.of(bytes);
  }

  Future<Bytes?> _open(Bytes box, Bytes key, [Bytes? boundTo]) async {
    if (box.length < _nonceLength + _macLength) {
      return null;
    }
    try {
      final opened = await _aead.decrypt(
        SecretBox.fromConcatenation(
          box.value,
          nonceLength: _nonceLength,
          macLength: _macLength,
        ),
        secretKey: SecretKey(key.value),
        aad: boundTo?.value ?? const <int>[],
      );
      return Bytes.of(opened);
    } on Object catch (_) {
      return null;
    }
  }
}
