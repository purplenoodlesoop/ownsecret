import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/undo/model/undo.dart";

final historyAsked = Event<void>();

final history = Store<History>.accum((ctx) {
  ctx.on(historyAsked).restart((_) async* {
    final talking = ctx.read(vault);
    if (talking == null) {
      yield (_) => const History.unknown(CallFailure.unreachableReason);
      return;
    }
    yield (now) => now is HistoryKnown ? now : const History.asking();
    final entryId = ctx.read(openEntryId);
    final standing = ctx.read(entries).entry(entryId, shared: false);
    try {
      final listed = await talking.versions(entryId: entryId);
      yield (_) => History.known(
        listed.versions
            .where(
              (one) =>
                  standing == null || one.version.toInt() < standing.version,
            )
            .toIList(),
      );
    } on VaultFailure catch (failure) {
      yield (_) => History.unknown(failure.reason);
    } on Object catch (error) {
      yield (_) => History.unknown(CallFailure.unforeseen(error));
    }
  });
  historyAsked(ctx);
  return const History.asking();
});
