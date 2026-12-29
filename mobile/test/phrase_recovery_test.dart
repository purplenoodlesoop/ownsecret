import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/model/recovery.dart";
import "package:ownsecret/signin/store/recovery.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";

import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/steps.dart";

void main() {
  Future<String> refusedWords(Harness harness, RecoveryPhrase phrase) async {
    final device = harness.device(name: "A new device", seed: 5).scope;
    recoveryServerTyped(device, Harness.server.text);
    recoveryWordsTyped(device, phrase.text);
    recoverySubmitted(device);
    final said = await device.until<Recovery, RecoveryTyping>(
      recovery,
      where: (held) => held.error != null,
    );
    expect(device.read(session), const Session.signedOut());
    return said.error!;
  }

  group("coming back by the phrase", () {
    test("brings the account back on a device that never held it", () async {
      final harness = await Harness.start();
      final first = harness.device(name: "First device").scope;
      final phrase = await first.signUpWith("ann@example.org");
      final held = await first.until<Session, SessionSignedIn>(session);
      final third = harness.device(name: "Third device", seed: 3).scope;
      recoveryServerTyped(third, Harness.server.text);
      recoveryWordsTyped(third, phrase.text);
      recoverySubmitted(third);
      final back = await third.until<Session, SessionSignedIn>(session);
      expect(back.material, held.material);
      expect(back.account.email.text, "ann@example.org");
      await harness.stop();
    });

    test("refuses key material the server has minted of itself", () async {
      final harness = await Harness.start();
      final ann = await harness.holderOn("ann@example.org");
      final minted = await ann.secrets.identity.mintedByTheServer(
        count: KeyMaterial.firstCount + 9,
      );
      harness.world.rekey(
        harness.world.accounts[ann.email]!,
        recoverySealed: (await Harness.cipher.sealTo(
          ann.secrets.identity.sealingKey,
          minted.encoded,
          const Purpose.keyMaterial(),
        )).value,
      );
      expect(
        await refusedWords(harness, ann.phrase),
        contains("not this account's own"),
      );
      await harness.stop();
    });

    test("refuses key material minted under an identity of the server's "
        "own", () async {
      final harness = await Harness.start();
      final ann = await harness.holderOn("ann@example.org");
      final minted = await MaterialSteps.underAnotherIdentity(
        count: KeyMaterial.firstCount + 9,
      );
      harness.world.rekey(
        harness.world.accounts[ann.email]!,
        recoverySealed: (await Harness.cipher.sealTo(
          ann.secrets.identity.sealingKey,
          minted.encoded,
          const Purpose.keyMaterial(),
        )).value,
      );
      expect(
        await refusedWords(harness, ann.phrase),
        contains("not this account's own"),
      );
      await harness.stop();
    });

    test("refuses words no account here answers to", () async {
      final harness = await Harness.start();
      final first = harness.device(name: "First device").scope;
      signUpEmailTyped(first, "ann@example.org");
      signUpServerTyped(first, Harness.server.text);
      signUpSubmitted(first);
      final abandoned = await first.until<SignUp, SignUpReading>(signUp);
      final second = harness.device(name: "Second device", seed: 2).scope;
      recoveryServerTyped(second, Harness.server.text);
      recoveryWordsTyped(second, abandoned.phrase.text);
      recoverySubmitted(second);
      final said = await second.until<Recovery, RecoveryTyping>(
        recovery,
        where: (held) => held.error != null,
      );
      expect(said.error, isNotNull);
      expect(second.read(session), const Session.signedOut());
      await harness.stop();
    });

    test("refuses words that are not twelve", () async {
      final harness = await Harness.start();
      final device = harness.device().scope;
      recoveryServerTyped(device, Harness.server.text);
      recoveryWordsTyped(device, "abandon ability able");
      recoverySubmitted(device);
      final said = await device.until<Recovery, RecoveryTyping>(
        recovery,
        where: (held) => held.error != null,
      );
      expect(said.error, contains("twelve words"));
      await harness.stop();
    });
  });
}
