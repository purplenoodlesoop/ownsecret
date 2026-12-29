import "dart:convert";

import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/join_reached.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart"
    show JoinRequest, NewDevice;
import "package:ownsecret/lattice/model/lattice_library.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());

  final secret = Bytes.of(utf8.encode("the account's key material"));

  Future<({DeviceSecrets device, JoinReached asking, JoinReached account})>
  joined({Bytes? elsewhere}) async {
    final device = await cipher.mintDeviceSecrets();
    final seed = cipher.mintKey();
    final opening = cipher.mintOpening();
    final request = JoinRequest(
      device: NewDevice(
        name: "a phone",
        publicKey: device.sealingKey!.value,
        signingKey: device.signingKey.value,
      ),
      joinCommitment: (await cipher.joinCommitmentOf(opening)).value,
      joinOpening: opening.value,
    );
    final asking = await cipher.askingSideOf(
      offering: cipher.joinOfferingOf(
        request.device,
        Bytes.of(request.joinCommitment),
      ),
      accountOffer: await cipher.accountOfferOf(seed, request),
      opening: opening,
    );
    return (
      device: device,
      asking: asking!,
      account: (await cipher.accountSideOf(
        elsewhere ?? seed,
        request..joinAnswer = asking.answer.value,
      ))!,
    );
  }

  group("what is sealed across a join", () {
    test("opens on the device the digits were reached with", () async {
      final (:device, :asking, :account) = await joined();
      expect(asking.code, account.code);
      final sealed = await cipher.sealAcrossJoin(
        sealingKey: device.sealingKey!,
        reached: account,
        secret: secret,
      );
      expect(
        await cipher.openAcrossJoin(
          sealingSeed: device.sealingSeed!,
          reached: asking,
          sealed: sealed,
        ),
        secret,
      );
    });

    test("opens as nothing where the transcript is another", () async {
      final (:device, :asking, :account) = await joined();
      final sealed = await cipher.sealAcrossJoin(
        sealingKey: device.sealingKey!,
        reached: account.copyWith(transcript: cipher.mintKey()),
        secret: secret,
      );
      expect(
        await cipher.openAcrossJoin(
          sealingSeed: device.sealingSeed!,
          reached: asking,
          sealed: sealed,
        ),
        isNull,
      );
    });

    test("opens as nothing where the account's part is another", () async {
      final (:device, :asking, :account) = await joined(
        elsewhere: cipher.mintKey(),
      );
      expect(asking.code, isNot(account.code));
      final sealed = await cipher.sealAcrossJoin(
        sealingKey: device.sealingKey!,
        reached: account.copyWith(transcript: asking.transcript),
        secret: Bytes.of(utf8.encode("material a server minted")),
      );
      expect(
        await cipher.openAcrossJoin(
          sealingSeed: device.sealingSeed!,
          reached: asking,
          sealed: sealed,
        ),
        isNull,
      );
    });

    test("is refused to a key nothing can be sealed to", () async {
      final joining = await joined();
      expect(
        () => cipher.sealAcrossJoin(
          sealingKey: Bytes.of(utf8.encode("not a key")),
          reached: joining.account,
          secret: cipher.mintKey(),
        ),
        throwsA(isA<UnsealableKey>()),
      );
    });

    test("is not answered to an offer of the former form", () async {
      expect(
        await cipher.askingSideOf(
          offering: cipher.mintKey(),
          accountOffer: await cipher.formerKeyOf(cipher.mintKey()),
          opening: cipher.mintOpening(),
        ),
        isNull,
      );
    });
  });
}
