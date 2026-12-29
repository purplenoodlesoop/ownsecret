import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/contacts/model/contacts_book.dart";
import "package:ownsecret/devices/model/cut_off_parts.dart";
import "package:ownsecret/devices/model/own_device.dart";
import "package:ownsecret/devices/model/rotation.dart";
import "package:ownsecret/entries/model/opening.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/renewal/model/standing.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/model/taking.dart";

final class AccountRotation {
  const AccountRotation({
    required this.vault,
    required this.keys,
    required this.secrets,
    required this.cutOffId,
  });

  static const attempts = 5;

  static const serverTooOld =
      "This server is older than the app and cannot do this yet. Nothing was "
      "changed.";

  final Vault vault;

  final Cipher keys;

  final AccountSecrets secrets;

  final String Function() cutOffId;

  Future<SessionSignedIn> moved(SessionSignedIn held) => _run(held, null);

  Future<SessionSignedIn> withoutDevice(
    SessionSignedIn held,
    String deviceId,
  ) => _run(held, deviceId);

  Future<SessionSignedIn> _run(SessionSignedIn held, String? cuttingOff) async {
    if (!await vault.takesPresentKeys()) {
      throw const VaultFailure(VaultProblem.refused, serverTooOld);
    }
    return _attempting(held, cuttingOff, attempts);
  }

  Future<SessionSignedIn> _attempting(
    SessionSignedIn before,
    String? cuttingOff,
    int left,
  ) async {
    final listed = await vault.list();
    final held =
        await keys.taken(before, Bytes.of(listed.sealedKeyMaterial)) ?? before;
    if (held.material.isBehind(listed.entries)) {
      throw const VaultFailure(VaultProblem.refused, Standing.behindReason);
    }
    final devices = await OwnDevice(
      vault: vault,
      keys: keys,
      held: held,
    ).known();
    if (cuttingOff == null
        ? !held.material.isFormer
        : devices.every((one) => one.deviceId != cuttingOff)) {
      return held;
    }
    final minted = await keys.mintedFrom(
      secrets,
      held.material,
      cuttingOff: cuttingOff,
    );
    final request = await keys.cutOffRequest(
      vault: vault,
      standing: held.material,
      secrets: secrets,
      account: held.account,
      contacts: await ContactsBook(
        vault: vault,
        keys: keys,
        material: held.material,
        accountId: held.account.accountId,
      ).fetch(),
      minted: minted,
      staying: await keys.stayingOf(
        held.material.seed,
        devices,
        cuttingOff: cuttingOff,
      ),
      listed: listed,
      kept: await vault.keptDays() == 0 ? null : await vault.versions(),
      cuttingOff: cuttingOff,
    );
    try {
      await vault.cutOff(CutOffParts.of(request, cutOffId: cutOffId()));
    } on VaultFailure catch (failure) {
      if (left <= 1 || !failure.worthReadingAgain) {
        rethrow;
      }
      return _attempting(held, cuttingOff, left - 1);
    }
    return held.holding(minted);
  }
}
