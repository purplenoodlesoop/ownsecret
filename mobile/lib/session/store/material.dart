import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/model/taking.dart";
import "package:ownsecret/session/store/session.dart";

extension MaterialArrival on StoreAcc<Object?> {
  Future<void> materialArrived(Bytes sealed) async {
    final held = read(session);
    if (held is! SessionSignedIn || sealed.length == 0) {
      return;
    }
    if (await read(cipher).taken(held, sealed) case final next?) {
      sessionKept(this, next);
    }
  }

  Future<void> mintedMaterialArrived(
    Iterable<pb.SealedKeyMaterial> minted,
  ) async {
    final held = read(session);
    if (held is! SessionSignedIn) {
      return;
    }
    final mine = minted
        .where((one) => one.deviceId == held.account.deviceId)
        .firstOrNull;
    if (mine != null) {
      await materialArrived(Bytes.of(mine.sealedKeyMaterial));
    }
  }

  Future<SessionSignedIn> withPresentKey(SessionSignedIn held) async {
    if (held.device.sealingSeed != null) {
      return held;
    }
    final keys = read(cipher);
    final renewed = held.copyWith(
      device: await keys.deviceSecretsOf(
        signingSeed: held.device.signingSeed,
        sealingSeed: keys.mintKey(),
        formerSealingSeed: held.device.formerSealingSeed,
      ),
    );
    await read(deviceStore).keep(renewed);
    sessionKept(this, renewed);
    return renewed;
  }
}
