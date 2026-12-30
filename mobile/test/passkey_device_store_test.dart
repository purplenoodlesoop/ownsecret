import "dart:convert";

import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";
import "package:ownsecret/session/model/browser_kept.dart";
import "package:ownsecret/session/model/kept.dart";
import "package:ownsecret/session/model/kept_sessions.dart";
import "package:ownsecret/session/model/passkey_device_store.dart";
import "package:ownsecret/session/model/passkeys.dart";
import "package:ownsecret/session/model/readiness.dart";
import "package:ownsecret/session/model/session.dart";

import "fake/kept_bench.dart";
import "fake/passkeys.dart";

extension on MemoryShelf {
  BrowserKept get kept =>
      BrowserKept.fromJson(jsonDecode(held.value!) as Map<String, Object?>);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const cipher = Cipher(LatticeLibrary());

  ({PasskeyDeviceStore store, FakePasskeys passkeys, MemoryShelf shelf})
  browser({PasskeyRefusal? refusal}) {
    final passkeys = FakePasskeys(cipher, refusal: refusal);
    final shelf = MemoryShelf();
    return (
      store: PasskeyDeviceStore(
        cipher: cipher,
        passkeys: passkeys,
        shelf: shelf,
      ),
      passkeys: passkeys,
      shelf: shelf,
    );
  }

  final bench = KeptBench.installed(cipher);

  group("what a browser keeps behind its passkey", () {
    test("comes back once the passkey gives its secret", () async {
      final (:store, :passkeys, shelf: _) = browser();
      final kept = await bench.aSession(count: 3);
      expect(await store.ready("ann@example.org"), const Readiness.ready());
      await store.keep(kept);
      expect(await store.read(), Kept.read(kept));
      expect(passkeys.asked.value, 1);
    });

    test("comes back from under a key of the former form, and lies under one "
        "of both kinds from then on", () async {
      final (:store, :passkeys, :shelf) = browser();
      final session = await bench.aSession();
      await store.ready("ann@example.org");
      final made = shelf.kept;
      final credential = Bytes.of(base64Decode(made.credential));
      final secret = await passkeys.secret(
        credential: credential,
        salt: Bytes.of(base64Decode(made.salt)),
      );
      final seed = cipher.mintKey();
      final former = await cipher.formerKeyOf(seed);
      final sealed = await cipher.sealFormerly(
        former,
        Bytes.of(
          utf8.encode(jsonEncode(const KeptSessions(cipher).held(session))),
        ),
      );
      await shelf.write(
        jsonEncode(
          made
              .copyWith(
                wrappedSeed: base64Encode(
                  (await cipher.wrapWith(
                    secret!,
                    seed,
                    boundTo: credential,
                  )).value,
                ),
                sealingKey: base64Encode(former.value),
              )
              .holding(base64Encode(sealed.value), device: "device")
              .toJson(),
        ),
      );
      expect(await store.read(), Kept.read(session));
      expect(base64Decode(shelf.kept.sealingKey).length, KeyLength.sealing);
      expect(
        Cipher.isPresentlySealed(Bytes.of(base64Decode(shelf.kept.session!))),
        isTrue,
      );
      expect(await store.read(), Kept.read(session));
    });

    test("is asked for the passkey on every read", () async {
      final (:store, :passkeys, shelf: _) = browser();
      await store.ready("ann@example.org");
      await store.keep(await bench.aSession());
      await store.read();
      await store.read();
      expect(passkeys.asked.value, 2);
    });

    test("holds nothing of the keys unwrapped", () async {
      final (:store, passkeys: _, :shelf) = browser();
      final kept = await bench.aSession();
      await store.ready("ann@example.org");
      await store.keep(kept);
      final held = shelf.held.value!;
      for (final secret in [
        kept.device.sealingSeed!,
        kept.device.signingSeed,
        kept.material.encoded,
      ]) {
        expect(held, isNot(contains(base64Encode(secret.value))));
      }
      expect(held, isNot(contains(kept.account.email.text)));
    });

    test("is refused, and kept, while the passkey is not given", () async {
      final (:store, :passkeys, :shelf) = browser();
      await store.ready("ann@example.org");
      await store.keep(await bench.aSession());
      passkeys.holding.value = PasskeyHolding.declines;
      expect(await store.read(), const Kept.refused());
      expect(shelf.held.value, isNotNull);
    });

    test("leaves no account where another passkey answers", () async {
      final (:store, :passkeys, :shelf) = browser();
      await store.ready("ann@example.org");
      await store.keep(await bench.aSession());
      passkeys.holding.value = PasskeyHolding.gone;
      expect(await store.read(), const Kept.read(Session.signedOut()));
      expect(shelf.held.value, isNull);
    });

    test("asks for nothing where nothing is kept", () async {
      final (:store, :passkeys, shelf: _) = browser();
      expect(await store.read(), const Kept.read(Session.signedOut()));
      expect(passkeys.asked.value, 0);
    });

    test("makes one passkey, however often it is readied", () async {
      final (:store, :passkeys, shelf: _) = browser();
      await store.ready("ann@example.org");
      await store.ready("ann@example.org");
      expect(passkeys.made.value, 1);
    });

    test("holds a sign-up without its answer in the same way, and one passkey "
        "serves for the next", () async {
      final (:store, :passkeys, :shelf) = browser();
      final begun = await bench.aSignUp();
      await store.ready("ann@example.org");
      await store.begin(begun);
      final held = shelf.held.value!;
      for (final secret in [
        begun.device.sealingSeed!,
        begun.device.signingSeed,
        begun.material.encoded,
      ]) {
        expect(held, isNot(contains(base64Encode(secret.value))));
      }
      expect(held, isNot(contains(begun.pair.email.text)));
      expect(await store.read(), Kept.read(Session.signedOut(begun: begun)));
      expect(passkeys.asked.value, 1);

      await store.giveUp();
      expect(await store.read(), const Kept.read(Session.signedOut()));
      await store.ready("ann@example.org");
      expect(passkeys.made.value, 1);

      await store.begin(begun);
      final session = await bench.aSession();
      await store.keep(session);
      expect(shelf.kept.begun, isNull);
      expect(await store.read(), Kept.read(session));
    });

    test("is gone after a wipe", () async {
      final (:store, passkeys: _, :shelf) = browser();
      await store.ready("ann@example.org");
      await store.keep(await bench.aSession());
      await store.wipe();
      expect(await store.read(), const Kept.read(Session.signedOut()));
      expect(shelf.held.value, isNull);
    });
  });

  group("a browser whose passkeys cannot keep the keys", () {
    for (final refusal in PasskeyRefusal.values) {
      test("is not ready, saying ${refusal.name}", () async {
        final (:store, passkeys: _, :shelf) = browser(refusal: refusal);
        expect(
          await store.ready("ann@example.org"),
          Readiness.refused(refusal.reason),
        );
        expect(shelf.held.value, isNull);
      });
    }
  });
}
