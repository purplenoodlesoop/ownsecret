import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/session/model/session.dart";

extension Taking on Cipher {
  Future<SessionSignedIn?> taken(SessionSignedIn held, Bytes sealed) async {
    final opened = await _openedBy(held.device, sealed);
    final material = opened == null ? null : KeyMaterial.decode(opened);
    if (material == null || !await _follows(held.material, material)) {
      return null;
    }
    return held.holding(material);
  }

  Future<Bytes?> _openedBy(DeviceSecrets device, Bytes sealed) async {
    if (Cipher.isPresentlySealed(sealed) && device.sealingSeed != null) {
      return openSealed(
        device.sealingSeed!,
        sealed,
        const Purpose.keyMaterial(),
      );
    }
    final former = device.formerSealingSeed;
    return former == null ? null : openFormerly(former, sealed);
  }

  Future<bool> _follows(KeyMaterial held, KeyMaterial next) async =>
      next.isAfter(held) &&
      switch ((held.isFormer, next.isFormer)) {
        (true, false) =>
          next.recovery.signingKey.classical == held.recovery.signingKey &&
              await vouchesFor(next.recovery, next),
        (false, true) => false,
        _ => await vouchesFor(held.recovery, next),
      };
}

extension Holding on SessionSignedIn {
  SessionSignedIn holding(KeyMaterial material) => copyWith(
    material: material,
    device: material.isFormer
        ? device
        : device.copyWith(formerSealingSeed: null),
  );
}
