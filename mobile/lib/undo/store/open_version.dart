import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/undo/model/undo.dart";
import "package:ownsecret/undo/model/versions.dart";

final openVersionNumber = Store<int>.accum((_) => 0);

final openVersionAsked = Event<void>();

final openVersion = Store<OpenVersion>.accum((ctx) {
  ctx.on(openVersionAsked).restart((_) async* {
    final awaited = await ctx.versionOpened(
      ctx.read(openEntryId),
      ctx.read(openVersionNumber),
    );
    yield (_) => awaited;
  });
  openVersionAsked(ctx);
  return const OpenVersion.opening();
});

extension OpeningVersions on StateSource {
  Future<OpenVersion> versionOpened(String entryId, int version) async {
    final talking = read(vault);
    final held = read(session);
    if (talking == null || held is! SessionSignedIn) {
      return const OpenVersion.failed(CallFailure.unreachableReason);
    }
    try {
      final given = await talking.readVersion(
        entryId: entryId,
        version: version,
      );
      final content = await read(cipher).openedVersion(
        held.material,
        given,
        ownerAccountId: held.account.accountId,
        entryId: entryId,
        version: version,
      );
      return content == null
          ? const OpenVersion.failed(OpenVersion.unopenedReason)
          : OpenVersion.opened(content, given.version.writtenAtMillis.toInt());
    } on VaultFailure catch (failure) {
      return OpenVersion.failed(failure.reason);
    } on Object catch (error) {
      return OpenVersion.failed(CallFailure.unforeseen(error));
    }
  }
}
