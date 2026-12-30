import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/undo/model/undo.dart";
import "package:ownsecret/undo/store/open_version.dart";

final deletedAsked = Event<void>();

final deleted = Store<Deleted>.accum((ctx) {
  ctx.on(deletedAsked).restart((_) async* {
    final talking = ctx.read(vault);
    if (talking == null) {
      yield (_) => const Deleted.unknown(CallFailure.unreachableReason);
      return;
    }
    yield (now) => now is DeletedKnown ? now : const Deleted.asking();
    try {
      final listed = (await talking.versions()).deleted;
      final rows = await Future.wait(
        listed.map(
          (one) async => DeletedRow(
            deleted: one,
            content: switch (await ctx.versionOpened(
              one.entryId,
              one.version.toInt(),
            )) {
              VersionOpened(:final content) => content,
              VersionOpening() || VersionFailed() => null,
            },
          ),
        ),
      );
      yield (_) => Deleted.known(rows.toIList());
    } on VaultFailure catch (failure) {
      yield (_) => Deleted.unknown(failure.reason);
    } on Object catch (error) {
      yield (_) => Deleted.unknown(CallFailure.unforeseen(error));
    }
  });
  ctx.on(entryListed).run((_) => deletedAsked(ctx));
  deletedAsked(ctx);
  return const Deleted.asking();
});
