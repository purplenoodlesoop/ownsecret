import "dart:convert";

import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/client/model/proven_calls.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:protobuf/protobuf.dart";

import "held.dart";
import "world.dart";

extension WorldProofs on World {
  Future<Bytes> provenBy(
    ServiceCall call,
    String method,
    GeneratedMessage request,
  ) async {
    final proof = ProvenCalls.proofOf(
      call.clientMetadata?[ProvenCalls.metadataKey],
    );
    if (proof == null || proof.method != method) {
      throw unprovenCall;
    }
    if (Bytes.of(proof.serverName) != name.value) {
      throw World.notThisServer;
    }
    final made = DateTime.fromMillisecondsSinceEpoch(
      proof.madeAtMillis.toInt(),
    );
    if (DateTime.now().add(ahead.value).difference(made).abs() >
        World.proofWindow) {
      throw unprovenCall;
    }
    final nonce = base64Encode(proof.nonce);
    if (!spent.add(nonce)) {
      throw unprovenCall;
    }
    final signingKey = Bytes.of(proof.signingKey);
    final signed = await cipher.verifyWith(
      signingKey,
      cipher.callProofMessage(
        serverName: Bytes.of(proof.serverName),
        method: proof.method,
        madeAtMillis: proof.madeAtMillis.toInt(),
        nonce: Bytes.of(proof.nonce),
        body: Bytes.of(request.writeToBuffer()),
      ),
      Bytes.of(proof.signature),
    );
    if (!signed) {
      throw unprovenCall;
    }
    return signingKey;
  }

  Future<void> provenAs(
    ServiceCall call,
    String method,
    GeneratedMessage request,
    NewDevice asking,
  ) async {
    if (await provenBy(call, method, request) != Bytes.of(asking.signingKey)) {
      throw unprovenCall;
    }
  }

  Future<(FakeAccount, FakeDevice)> caller(
    ServiceCall call,
    String method,
    GeneratedMessage request,
  ) async {
    final (account, device) = await anyCaller(call, method, request);
    if (account.hasMoved && Bytes.of(device.publicKey).isFormerKey) {
      throw World.appTooOld;
    }
    return (account, device);
  }

  Future<(FakeAccount, FakeDevice)> anyCaller(
    ServiceCall call,
    String method,
    GeneratedMessage request,
  ) async {
    final key = await provenBy(call, method, request);
    for (final account in accounts.values) {
      for (final device in account.devices.values) {
        if (Bytes.of(device.signingKey) == key) {
          return (account, device);
        }
      }
    }
    throw former.value || removed.contains(key)
        ? World.notOurs
        : World.notKnown;
  }
}
