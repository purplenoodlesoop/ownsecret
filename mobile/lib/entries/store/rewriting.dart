import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/opening.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/finishing/store/finishing.dart";

extension Rewriting on StateSource {
  static const attempts = 5;

  Future<T> rewriting<T>(
    VaultEntry standing,
    Future<T> Function(VaultEntry standing) attempt,
  ) => _attempting(standing, attempt, attempts);

  Future<T> _attempting<T>(
    VaultEntry standing,
    Future<T> Function(VaultEntry standing) attempt,
    int left,
  ) async {
    try {
      return await attempt(standing);
    } on VaultFailure catch (failure) {
      if (failure.problem != VaultProblem.overtaken || left <= 1) {
        rethrow;
      }
      return _attempting(
        await standingAfresh(standing.entryId),
        attempt,
        left - 1,
      );
    }
  }

  Future<VaultEntry> standingAfresh(String entryId) async {
    final hands = atHand;
    if (hands == null) {
      throw VaultFailure(VaultProblem.sealed, unheld("that was done"));
    }
    final listed = await hands.vault.list();
    final sealed = listed.entries
        .where((entry) => entry.entryId == entryId && !entry.shared)
        .firstOrNull;
    if (sealed == null) {
      throw const VaultFailure(VaultProblem.gone, VaultFailure.goneReason);
    }
    return await read(cipher).openedEntry(hands.session.material, sealed) ??
        (throw const VaultFailure(
          VaultProblem.gone,
          VaultFailure.unopenedReason,
        ));
  }
}
