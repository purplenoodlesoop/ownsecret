import "dart:convert";
import "dart:math";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());

  group("what a phrase derives", () {
    test("is the same every time", () async {
      final phrase = RecoveryPhrase.mint(Random(3));
      final once = await cipher.accountSecretsOf(phrase);
      final again = await cipher.accountSecretsOf(phrase);
      expect(once, again);
    });

    test("is different when one word changes", () async {
      final phrase = RecoveryPhrase.mint(Random(5));
      final changed = RecoveryPhrase(
        words: phrase.words.put(
          0,
          phrase.words.first == "abandon" ? "ability" : "abandon",
        ),
      );
      final first = await cipher.accountSecretsOf(phrase);
      final second = await cipher.accountSecretsOf(changed);
      expect(first.identity, isNot(second.identity));
      expect(first.sealingSeed, isNot(second.sealingSeed));
    });

    test("signs in a way the identity alone verifies", () async {
      final mine = await cipher.accountSecretsOf(
        RecoveryPhrase.mint(Random(19)),
      );
      final theirs = await cipher.accountSecretsOf(
        RecoveryPhrase.mint(Random(23)),
      );
      final message = cipher.mintKey();
      final signature = await cipher.signAsAccount(mine, message);
      expect(
        await cipher.verifiesAs(mine.identity.signingKey, message, signature),
        isTrue,
      );
      expect(
        await cipher.verifiesAs(theirs.identity.signingKey, message, signature),
        isFalse,
      );
    });
  });

  group("a signature by a phrase", () {
    test("needs both of its halves", () async {
      final mine = await cipher.accountSecretsOf(
        RecoveryPhrase.mint(Random(19)),
      );
      final theirs = await cipher.accountSecretsOf(
        RecoveryPhrase.mint(Random(23)),
      );
      final message = cipher.mintKey();
      final own = await cipher.signAsAccount(mine, message);
      final other = await cipher.signAsAccount(theirs, message);
      for (final mixed in [
        [
          ...own.from(0, KeyLength.formerSignature).value,
          ...other.from(KeyLength.formerSignature).value,
        ],
        [
          ...other.from(0, KeyLength.formerSignature).value,
          ...own.from(KeyLength.formerSignature).value,
        ],
        own.from(0, KeyLength.formerSignature).value,
      ]) {
        expect(
          await cipher.verifiesAs(
            mine.identity.signingKey,
            message,
            Bytes.of(mixed),
          ),
          isFalse,
        );
      }
    });
  });

  group("an entry", () {
    const content = EntryContent(
      name: "Bank of Nowhere",
      fields: IListConst<EntryField>([
        EntryField(key: "username", value: "hedgehog"),
        EntryField(key: "password", value: "correct horse"),
      ]),
    );

    test("comes back exactly as it went in", () async {
      final key = cipher.mintKey();
      final sealed = await cipher.sealEntry(key, content);
      expect(await cipher.openEntry(key, sealed), content);
    });

    test("carries none of its own words once sealed", () async {
      final key = cipher.mintKey();
      final sealed = await cipher.sealEntry(key, content);
      final readable = latin1.decode(sealed.value, allowInvalid: true);
      for (final word in [
        "Bank of Nowhere",
        "username",
        "hedgehog",
        "password",
        "correct horse",
      ]) {
        expect(readable.contains(word), isFalse, reason: word);
      }
    });

    test("does not open with another key", () async {
      final sealed = await cipher.sealEntry(cipher.mintKey(), content);
      expect(await cipher.openEntry(cipher.mintKey(), sealed), isNull);
    });

    test("does not open in another entry's place, or another's", () async {
      final key = cipher.mintKey();
      final bound = cipher.entrySealBinding(
        accountId: "account-0",
        entryId: "entry-0",
        version: 1,
        formerly: false,
      );
      final sealed = await cipher.sealEntry(key, content, boundTo: bound);
      expect(await cipher.openEntry(key, sealed, boundTo: bound), content);
      for (final elsewhere in [
        cipher.entrySealBinding(
          accountId: "account-1",
          entryId: "entry-0",
          version: 1,
          formerly: false,
        ),
        cipher.entrySealBinding(
          accountId: "account-0",
          entryId: "entry-1",
          version: 1,
          formerly: false,
        ),
        cipher.entrySealBinding(
          accountId: "account-0",
          entryId: "entry-0",
          version: 2,
          formerly: false,
        ),
      ]) {
        expect(await cipher.openEntry(key, sealed, boundTo: elsewhere), isNull);
      }
    });
  });
}
