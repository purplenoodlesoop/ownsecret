import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/purpose.dart";
import "package:ownsecret/transfer/model/export_file.dart";
import "package:ownsecret/transfer/model/transfer.dart";
import "package:ownsecret/transfer/store/transfer.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/steps.dart";
import "fake/transferring.dart";

void main() {
  Future<Transferring> started() async {
    final given = await Transferring.start();
    addTearDown(given.harness.stop);
    return given;
  }

  group("an export", () {
    test("asks for nothing and is handed over", () async {
      final Transferring(:hers, :hersHolding, :hersExported) = await started();
      await hersHolding("Mail");
      final written = await hersExported();
      expect(hers.exports.handed.value!.fileName, endsWith(".json"));
      expect(
        hers.scope.read(transfer),
        const Transfer.done("One entry exported."),
      );
      expect(ExportFile.read(written)!.entries.length, 1);
    });

    test(
      "holds what its author owns and none of what is shared with them",
      () async {
        final Transferring(:bob, :his, :hersHolding, :hersInvited) =
            await started();
        final entryId = await hersHolding("Mail");
        await hersInvited(entryId);
        await his.saved("His own".named("Username", "bob"), 21);
        exportAsked(his.scope);
        await his.scope.until<Transfer, TransferDone>(transfer);
        final file = ExportFile.read(his.exports.handed.value!.bytes)!;
        expect(file.entries.map((entry) => entry.id), isNot(contains(entryId)));
      },
    );

    test("is unreadable without the phrase that protects it", () async {
      final Transferring(:ann, :bob, :hersHolding, :hersExported) =
          await started();
      await hersHolding("Mail");
      final written = await hersExported();
      final sealed = ExportFile.read(written)!.entries.single;
      expect(
        await Harness.cipher.openSealed(
          bob.secrets.sealingSeed,
          sealed.sealedEntryKey,
          Purpose.exportKey(sealed.id),
        ),
        isNull,
      );
      expect(
        await Harness.cipher.openSealed(
          ann.secrets.sealingSeed,
          sealed.sealedEntryKey,
          Purpose.exportKey(sealed.id),
        ),
        isNotNull,
      );
    });
  });

  group("two entries that share a name", () {
    test("coexist, and one is never taken for the other", () async {
      final Transferring(
        :ann,
        :hers,
        :his,
        :hersHolding,
        :hersExported,
        :hisImport,
      ) = await started();
      await hersHolding("Mail", 30);
      await hersHolding("Mail", 31);
      expect(hers.entriesHeld.length, 2);
      his.imports.picked.value = await hersExported();
      await hisImport(ann.phrase.text);
      final held = await his.untilListed((listed) => listed.length == 2);
      expect(held.map((entry) => entry.entryId).toSet().length, 2);
    });
  });
}
