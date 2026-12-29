import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/devices/model/rotation.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/session/model/session.dart";

final class OwnDevice {
  const OwnDevice({
    required this.vault,
    required this.keys,
    required this.held,
  });

  final Vault vault;

  final Cipher keys;

  final SessionSignedIn held;

  Future<IList<pb.Device>> known() async {
    final listed = await _listed();
    final own = listed
        .where((one) => one.deviceId == held.account.deviceId)
        .firstOrNull;
    final sealingKey = held.device.sealingKey;
    if (own == null ||
        sealingKey == null ||
        own.carriedKey == sealingKey &&
            await keys.knows(held.material.seed, own)) {
      return listed;
    }
    await vault.renewDevice(
      sealingKey: sealingKey,
      vouch: await keys.vouchOf(
        held.material.seed,
        signingKey: held.device.signingKey,
        sealingKey: sealingKey,
      ),
    );
    return _listed();
  }

  Future<void> welcoming(IList<pb.Device> listed) async {
    final former = held.material.formerSeed;
    if (former == null) {
      return;
    }
    for (final late in await keys.stayingOf(former, listed)) {
      await vault.welcomeDevice(await keys.materialFor(late, held.material));
    }
  }

  Future<IList<pb.Device>> _listed() async =>
      (await vault.devices()).devices.toIList();
}
