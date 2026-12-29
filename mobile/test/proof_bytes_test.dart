import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";

import "fake/harness.dart";
import "fake/vectors.dart";

void main() {
  final aServer = Bytes.of(const [1, 2, 3, 4]);
  final anotherServer = Bytes.of(const [5, 6, 7, 8]);

  group("the bytes a call's proof is signed over", () {
    test("are the ones the file says, which the server verifies against", () {
      final held = "call-proof.txt".vectors;
      expect(held, isNotEmpty);
      for (final line in held) {
        final [server, method, made, nonce, body, bytes] = line;
        expect(
          Harness.cipher
              .callProofMessage(
                serverName: server.unhex,
                method: method.plain,
                madeAtMillis: int.parse(made),
                nonce: nonce.unhex,
                body: body.unhex,
              )
              .value
              .hex,
          bytes,
          reason: "$server $method $made $nonce $body",
        );
      }
    });

    test("differ when the method does, so one call's proof is no other's", () {
      final nonce = Harness.cipher.mintNonce();
      expect(
        Harness.cipher.callProofMessage(
          serverName: aServer,
          method: "/ownsecret.v1.Entries/ListEntries",
          madeAtMillis: 1,
          nonce: nonce,
          body: Bytes.of(const [1]),
        ),
        isNot(
          Harness.cipher.callProofMessage(
            serverName: aServer,
            method: "/ownsecret.v1.Devices/CutOffDevice",
            madeAtMillis: 1,
            nonce: nonce,
            body: Bytes.of(const [1]),
          ),
        ),
      );
    });

    test("differ when the body does, so no proof stands in front of "
        "another message", () {
      final nonce = Harness.cipher.mintNonce();
      expect(
        Harness.cipher.callProofMessage(
          serverName: aServer,
          method: "/ownsecret.v1.Entries/UpdateEntry",
          madeAtMillis: 1,
          nonce: nonce,
          body: Bytes.of(const [1, 2, 3]),
        ),
        isNot(
          Harness.cipher.callProofMessage(
            serverName: aServer,
            method: "/ownsecret.v1.Entries/UpdateEntry",
            madeAtMillis: 1,
            nonce: nonce,
            body: Bytes.of(const [4, 5, 6]),
          ),
        ),
      );
    });

    test("differ when the server does, so no proof proves a call "
        "elsewhere", () {
      final nonce = Harness.cipher.mintNonce();
      expect(
        Harness.cipher.callProofMessage(
          serverName: aServer,
          method: "/ownsecret.v1.Entries/ListEntries",
          madeAtMillis: 1,
          nonce: nonce,
          body: Bytes.of(const [1]),
        ),
        isNot(
          Harness.cipher.callProofMessage(
            serverName: anotherServer,
            method: "/ownsecret.v1.Entries/ListEntries",
            madeAtMillis: 1,
            nonce: nonce,
            body: Bytes.of(const [1]),
          ),
        ),
      );
    });
  });
}
