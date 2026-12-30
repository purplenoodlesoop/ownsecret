import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/sealing.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/finishing/model/side_by_side.dart";
import "package:ownsecret/finishing/store/finishing.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/session/model/reach.dart";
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
    final awaited = await ctx.finishingOff(
      () => ctx._guarded(() => ctx._importing(waiting.picked, secret)),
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
      return Transfer.failed(unheld("anything was exported"));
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
    final hands = atHand;
    final before = read(entries);
    if (hands == null) {
      return Transfer.failed(unheld("anything was imported"));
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
      ReadingOpened(:final entries) => await _listing(hands, before, entries),
    };
  }

  Future<Transfer> _listing(
    AtHand hands,
    Entries before,
    IList<Imported> coming,
  ) async {
    final standing = coming.against(before);
    if (standing.clashes || standing.missing.isEmpty && coming.isNotEmpty) {
      return const Transfer.failed(
        "That file holds an entry this account already owns. "
        "Nothing was imported.",
      );
    }
    final missing = standing.missing;
    final made = <String>{};
    final reasons = <String>[];
    await missing.eachOf((entry) async {
      try {
        entryListed(this, await _made(hands, entry));
        made.add(entry.id);
        return true;
      } on Object catch (error) {
        reasons.add(_reasonOf(error));
        return false;
      }
    });
    return switch (reasons.firstOrNull) {
      null => Transfer.done(_counted(missing.length, "imported")),
      final String reason when made.isEmpty => Transfer.failed(reason),
      final String reason => Transfer.failed(
        "$reason ${made.length} of ${missing.length} entries were imported. "
        "Import the same file again to bring in the rest.",
      ),
    };
  }

  String _reasonOf(Object error) {
    if (error is! VaultFailure) {
      return CallFailure.unforeseen(error);
    }
    if (error.problem == VaultProblem.unreachable) {
      reachObserved(this, Reach.unreachable(error.reason));
    }
    return error.problem == VaultProblem.sealed
        ? unheld("the server said that all of it was imported")
        : error.reason;
  }

  Future<pb.Entry> _made(AtHand hands, Imported entry) async {
    final material = hands.session.material;
    final keys = read(cipher);
    final entryKey = keys.mintEntryKey(material);
    final sealedContent = await keys.sealedFor(
      entryKey: entryKey,
      content: entry.content,
      ownerAccountId: hands.session.account.accountId,
      entryId: entry.id,
      version: VaultEntry.firstVersion,
    );
    return hands.vault.create(
      entryId: entry.id,
      sealedContent: sealedContent,
      sealedEntryKey: await keys.keepEntryKey(material, entryKey, entry.id),
    );
  }

  static String _counted(int many, String what) =>
      many == 1 ? "One entry $what." : "$many entries $what.";
}
