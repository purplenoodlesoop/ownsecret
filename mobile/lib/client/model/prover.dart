import "package:fixnum/fixnum.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as contract;

part "prover.freezed.dart";

abstract interface class Prover {
  Future<contract.CallProof> proofFor(
    Bytes serverName,
    String method,
    Bytes body,
  );
}

@freezed
abstract class KeyProver with _$KeyProver implements Prover {
  const KeyProver._();

  const factory KeyProver({
    required Cipher cipher,
    required Bytes signingSeed,
    required Bytes signingKey,
  }) = _KeyProver;

  factory KeyProver.of(Cipher cipher, DeviceSecrets device) => KeyProver(
    cipher: cipher,
    signingSeed: device.signingSeed,
    signingKey: device.signingKey,
  );

  @override
  Future<contract.CallProof> proofFor(
    Bytes serverName,
    String method,
    Bytes body,
  ) async {
    final madeAt = DateTime.now().millisecondsSinceEpoch;
    final nonce = cipher.mintNonce();
    return contract.CallProof(
      serverName: serverName.value,
      signingKey: signingKey.value,
      method: method,
      madeAtMillis: Int64(madeAt),
      nonce: nonce.value,
      signature: (await cipher.signWith(
        signingSeed,
        cipher.callProofMessage(
          serverName: serverName,
          method: method,
          madeAtMillis: madeAt,
          nonce: nonce,
          body: body,
        ),
      )).value,
    );
  }
}
