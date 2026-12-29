import "package:caffeine/caffeine.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/share/store/shares.dart";
import "package:ownsecret/transfer/model/transfer.dart";
import "package:ownsecret/transfer/store/transfer.dart";

import "entries.dart";
import "harness.dart";
import "holder_steps.dart";
import "steps.dart";

final class Transferring {
  const Transferring({
    required this.harness,
    required this.ann,
    required this.bob,
  });

  static Future<Transferring> start() async {
    final harness = await Harness.start();
    return Transferring(
      harness: harness,
      ann: await harness.holderOn("ann@example.org", name: "Hers"),
      bob: await harness.holderOn("bob@example.org", name: "His", seed: 2),
    );
  }

  final Harness harness;

  final Holder ann;

  final Holder bob;

  Device get hers => ann.device;

  Device get his => bob.device;

  Future<String> hersHolding(String name, [int seed = 20]) =>
      hers.saved(name.named("Username", "ann"), seed);

  Future<Transfer> settled(Device device, void Function() ask) =>
      device.scope.after<Transfer, Transfer>(
        transfer,
        ask,
        where: (held) => held is! TransferWorking,
      );

  Future<List<int>> hersExported() async {
    await settled(hers, () => exportAsked(hers.scope));
    return hers.exports.handed.value!.bytes;
  }

  Future<void> hersInvited(String entryId) async {
    inviteAsked(hers.scope, (entryId: entryId, email: bob.email));
    await his.untilInvited(
      (waiting) => waiting.any((one) => one.entryId == entryId),
    );
    invitationAccepted(his.scope, entryId);
    await his.untilListed(
      (listed) => listed.any((entry) => entry.entryId == entryId),
    );
  }

  Future<Transfer> hisImport(String secret) async {
    final picked = await settled(his, () => importAsked(his.scope));
    return picked is TransferNeeding
        ? settled(his, () => importSecretGiven(his.scope, secret))
        : picked;
  }
}
