import "dart:convert";

import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/session/model/browser_kept.dart";
import "package:ownsecret/session/model/device_store.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/kept_sessions.dart";
import "package:ownsecret/session/model/passkeys.dart";
import "package:ownsecret/session/model/readiness.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/signup/model/new_account.dart";

final class PasskeyDeviceStore implements DeviceStore {
  const PasskeyDeviceStore({
    required this.cipher,
    required this.passkeys,
    required this.shelf,
  });

  final Cipher cipher;

  final Passkeys passkeys;

  final Shelf shelf;

  KeptSessions get _sessions => KeptSessions(cipher);

  @override
  Future<Readiness> ready(String named) async {
    if (await _kept() != null) {
      return const Readiness.ready();
    }
    final salt = cipher.mintKey();
    switch (await passkeys.enrol(salt: salt, named: named)) {
      case EnrolmentRefused(:final refusal):
        return Readiness.refused(refusal.reason);
      case EnrolmentMade(:final credential, :final secret):
        await _put(
          await _keyed(
            credential,
            secret,
            (wrappedSeed, sealingKey) => BrowserKept(
              credential: base64Encode(credential.value),
              salt: base64Encode(salt.value),
              wrappedSeed: wrappedSeed,
              sealingKey: sealingKey,
            ),
          ),
        );
        return const Readiness.ready();
    }
  }

  @override
  Future<void> keep(SessionSignedIn session) async {
    final kept = await _kept();
    if (kept == null) {
      throw StateError("A session is kept only where a passkey was made.");
    }
    await _put(await _holding(kept, session));
    await shelf.persist();
  }

  @override
  Future<void> begin(NewAccount account) async {
    final kept = await _kept();
    if (kept == null) {
      throw StateError("A sign-up is kept only where a passkey was made.");
    }
    await _put(
      kept.copyWith(
        begun: await _sealed(
          kept,
          _sessions.begun(account),
          const Purpose.keptSignUp(),
        ),
      ),
    );
  }

  @override
  Future<void> giveUp() async {
    final kept = await _kept();
    if (kept?.begun != null) {
      await _put(kept!.copyWith(begun: null));
    }
  }

  Future<BrowserKept> _holding(
    BrowserKept kept,
    SessionSignedIn session,
  ) async => kept.holding(
    await _sealed(kept, _sessions.held(session), const Purpose.keptSession()),
    device: session.account.deviceId,
  );

  Future<String> _sealed(
    BrowserKept kept,
    Map<String, Object?> held,
    Purpose purpose,
  ) async {
    final plain = Bytes.of(utf8.encode(jsonEncode(held)));
    final sealingKey = _bytes(kept.sealingKey);
    final sealed = sealingKey.isFormerKey
        ? await cipher.sealFormerly(sealingKey, plain)
        : await cipher.sealTo(sealingKey, plain, purpose);
    return base64Encode(sealed.value);
  }

  Future<BrowserKept> _keyed(
    Bytes credential,
    Bytes secret,
    BrowserKept Function(String wrappedSeed, String sealingKey) kept,
  ) async {
    final seed = cipher.mintKey();
    final wrapped = await cipher.wrapWith(secret, seed, boundTo: credential);
    return kept(
      base64Encode(wrapped.value),
      base64Encode((await cipher.sealingKeyOf(seed)).value),
    );
  }

  Future<void> _renewing(
    BrowserKept kept,
    Bytes credential,
    Bytes secret,
    SessionSignedIn session,
  ) async {
    if (_bytes(kept.sealingKey).isFormerKey) {
      final renewed = await _keyed(
        credential,
        secret,
        (wrappedSeed, sealingKey) =>
            kept.copyWith(wrappedSeed: wrappedSeed, sealingKey: sealingKey),
      );
      await _put(await _holding(renewed, session));
    } else if (kept.device == null) {
      await _put(kept.copyWith(device: session.account.deviceId));
    }
  }

  @override
  Future<Kept> read() async {
    final kept = await _kept();
    final sealed = kept?.session ?? kept?.begun;
    if (kept == null || sealed == null) {
      return const Kept.read(Session.signedOut());
    }
    final credential = _bytes(kept.credential);
    final secret = await passkeys.secret(
      credential: credential,
      salt: _bytes(kept.salt),
    );
    if (secret == null) {
      return const Kept.refused();
    }
    final session = await _opened(kept, credential, secret, _bytes(sealed));
    if (session is SessionSignedIn) {
      await _renewing(kept, credential, secret, session);
    }
    return Kept.read(session ?? await _forgotten());
  }

  @override
  Future<void> wipe() => shelf.clear();

  @override
  Future<bool> holdsAnother(String deviceId) async {
    final kept = await _kept();
    return kept != null && !kept.isOf(deviceId);
  }

  @override
  bool get forgettable => true;

  Future<Session?> _opened(
    BrowserKept kept,
    Bytes credential,
    Bytes secret,
    Bytes sealed,
  ) async {
    final seed = await cipher.unwrapWith(
      secret,
      _bytes(kept.wrappedSeed),
      boundTo: credential,
    );
    final opened = seed == null
        ? null
        : _bytes(kept.sealingKey).isFormerKey
        ? await cipher.openFormerly(seed, sealed)
        : await cipher.openSealed(
            seed,
            sealed,
            kept.session == null
                ? const Purpose.keptSignUp()
                : const Purpose.keptSession(),
          );
    if (opened == null) {
      return null;
    }
    try {
      final decoded = jsonDecode(utf8.decode(opened.value));
      return kept.session == null
          ? await _sessions.begunOf(decoded)
          : await _sessions.of(decoded);
    } on FormatException catch (_) {
      return null;
    }
  }

  Future<Session> _forgotten() async {
    await wipe();
    return const Session.signedOut();
  }

  Future<BrowserKept?> _kept() async {
    final raw = await shelf.read();
    if (raw == null) {
      return null;
    }
    try {
      return BrowserKept.fromJson(jsonDecode(raw) as Map<String, Object?>);
    } on Object catch (_) {
      await wipe();
      return null;
    }
  }

  Future<void> _put(BrowserKept kept) => shelf.write(jsonEncode(kept.toJson()));

  static Bytes _bytes(String encoded) => Bytes.of(base64Decode(encoded));
}
