import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/sealing.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/transfer/model/export_file.dart";
import "package:ownsecret/transfer/model/exporting.dart";
import "package:ownsecret/transfer/model/imported.dart";
import "package:ownsecret/transfer/model/keepass_database.dart";
import "package:ownsecret/transfer/model/reading.dart";
import "package:ownsecret/transfer/model/target.dart";
import "package:ownsecret/transfer/model/transfer.dart";

final exportAsked = Event<void>();

final importAsked = Event<void>();

final importSecretGiven = Event<String>();

final importAbandoned = Event<void>();

final importPhraseTyped = Event<String>();

final importPasswordTyped = Event<String>();

final transferForgotten = Event<void>();

final exportTarget = Store<ExportTarget>.accum(
  (_) => const PlatformExportTarget(),
);

final importSource = Store<ImportSource>.accum(
  (_) => const PlatformImportSource(),
);

final transfer = Store<Transfer>.accum((ctx) {
  ctx.on(exportAsked).drop((_) async* {
    yield (_) => const Transfer.working();
    final awaited = await ctx._guarded(ctx._exporting);
    yield (_) => awaited;
  });

  ctx.on(importAsked).drop((_) async* {
    yield (_) => const Transfer.working();
    final awaited = await ctx._guarded(ctx._picking);
    yield (_) => awaited;
  });

  ctx.on(importSecretGiven).drop((secret) async* {
    final waiting = ctx.current;
    if (waiting is! TransferNeeding) {
      return;
    }
    yield (_) => const Transfer.working();
    final awaited = await ctx._guarded(
      () => ctx._importing(waiting.picked, secret),
    );
    yield (_) => awaited;
  });

  ctx
    ..on(importAbandoned).set((_) => const Transfer.idle())
    ..on(transferForgotten).set((_) => const Transfer.idle());

  return const Transfer.idle();
});

extension on StoreAcc<Transfer> {
  Future<Transfer> _guarded(Future<Transfer> Function() act) async {
    try {
      return await act();
    } on Object catch (error) {
      return Transfer.failed(CallFailure.unforeseen(error));
    }
  }

  Future<Transfer> _exporting() async {
    final material = read(session).held;
    if (material == null) {
      return const Transfer.failed("This device holds no account.");
    }
    final held = read(entries).owned;
    final taken = await read(exportTarget).hand(
      fileName: ExportFile.nameAt(DateTime.now()),
      bytes: (await read(cipher).exported(material.recovery, held)).bytes,
    );
    return taken
        ? Transfer.done(_counted(held.length, "exported"))
        : const Transfer.idle();
  }

  Future<Transfer> _picking() async {
    final picked = await read(importSource).pick();
    if (picked == null) {
      return const Transfer.idle();
    }
    final kind = KeepassKind.of(picked);
    if (kind != null) {
      return Transfer.needing(Picked.keepass(kind, Bytes.of(picked)));
    }
    final file = ExportFile.read(picked);
    return file == null
        ? const Transfer.failed(
            "That file is neither an OwnSecret export nor a KeePass database.",
          )
        : Transfer.needing(Picked.export(file));
  }

  Future<Transfer> _importing(Picked picked, String secret) async {
    final talking = read(vault);
    final material = read(session).held;
    final held = read(session);
    if (talking == null || material == null || held is! SessionSignedIn) {
      return const Transfer.failed("This device holds no account.");
    }
    final opened = switch (picked) {
      PickedExport(:final file) => await Reading.ofExport(
        read(cipher),
        file,
        secret,
      ),
      PickedKeepass(:final kind, :final bytes) => await Reading.ofKeepass(
        kind,
        bytes,
        secret,
      ),
    };
    return switch (opened) {
      ReadingRefused(:final reason) => Transfer.failed(reason),
      ReadingOpened(:final entries) => await _listing(
        talking,
        material,
        held.account.accountId,
        entries,
      ),
    };
  }

  Future<Transfer> _listing(
    Vault talking,
    KeyMaterial material,
    String accountId,
    IList<Imported> coming,
  ) async {
    final standing = coming.against(read(entries));
    if (standing.clashes || standing.missing.isEmpty && coming.isNotEmpty) {
      return const Transfer.failed(
        "That file holds an entry this account already owns. "
        "Nothing was imported.",
      );
    }
    final missing = standing.missing;
    for (final (at, entry) in missing.indexed) {
      try {
        entryListed(this, await _made(talking, material, accountId, entry));
      } on Object catch (error) {
        if (error case VaultFailure(
          problem: VaultProblem.unreachable,
          :final reason,
        )) {
          reachObserved(this, Reach.unreachable(reason));
        }
        final reason = error is VaultFailure
            ? error.reason
            : CallFailure.unforeseen(error);
        return Transfer.failed(
          at == 0
              ? reason
              : "$reason $at of ${missing.length} entries were imported. "
                    "Import the same file again to bring in the rest.",
        );
      }
    }
    return Transfer.done(_counted(missing.length, "imported"));
  }

  Future<pb.Entry> _made(
    Vault talking,
    KeyMaterial material,
    String accountId,
    Imported entry,
  ) async {
    final keys = read(cipher);
    final entryKey = keys.mintEntryKey(material);
    final sealedContent = await keys.sealedFor(
      entryKey: entryKey,
      content: entry.content,
      ownerAccountId: accountId,
      entryId: entry.id,
      version: VaultEntry.firstVersion,
    );
    return talking.create(
      entryId: entry.id,
      sealedContent: sealedContent,
      sealedEntryKey: await keys.keepEntryKey(material, entryKey, entry.id),
    );
  }

  static String _counted(int many, String what) =>
      many == 1 ? "One entry $what." : "$many entries $what.";
}
