import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";
import "package:ownsecret/transfer/model/transfer.dart";

import "fake/entries.dart";
import "fake/steps.dart";
import "fake/transferring.dart";

void main() {
  Future<Transferring> started() async {
    final given = await Transferring.start();
    addTearDown(given.harness.stop);
    return given;
  }

  group("an import", () {
    test("leaves another account's entries the importer's own", () async {
      final Transferring(:ann, :his, :hersHolding, :hersExported, :hisImport) =
          await started();
      await hersHolding("Mail");
      his.imports.picked.value = await hersExported();
      expect(
        await hisImport(ann.phrase.text),
        const Transfer.done("One entry imported."),
      );
      final held = await his.untilListed((listed) => listed.length == 1);
      expect(held.single.content, "Mail".named("Username", "ann"));
      expect(held.single.owned, isTrue);
    });

    test("leaves what it imported in name order among his own", () async {
      final Transferring(
        :ann,
        :bob,
        :his,
        :hersHolding,
        :hersExported,
        :hisImport,
      ) = await started();
      await hersHolding("Mail");
      await his.saved("Zebra".named("Username", "bob"), 22);
      his.imports.picked.value = await hersExported();
      expect(
        await hisImport(ann.phrase.text),
        const Transfer.done("One entry imported."),
      );
      await his.untilListed((listed) => listed.length == 2);
      expect(his.scope.entryRows.map((entry) => entry.title), [
        "Mail",
        "Zebra",
      ]);
    });

    test("imports nothing the second time, and says why", () async {
      final Transferring(:ann, :his, :hersHolding, :hersExported, :hisImport) =
          await started();
      await hersHolding("Mail");
      his.imports.picked.value = await hersExported();
      await hisImport(ann.phrase.text);
      await his.untilListed((listed) => listed.length == 1);
      expect(await hisImport(ann.phrase.text), isA<TransferFailed>());
      expect(his.entriesHeld.length, 1);
    });

    test(
      "leaves a copy of its own beside an entry only shared with it",
      () async {
        final Transferring(
          :ann,
          :his,
          :hersHolding,
          :hersExported,
          :hersInvited,
          :hisImport,
        ) = await started();
        final entryId = await hersHolding("Mail");
        await hersInvited(entryId);
        expect(his.entriesHeld.single.shared, isTrue);

        his.imports.picked.value = await hersExported();
        await hisImport(ann.phrase.text);
        final held = await his.untilListed((listed) => listed.length == 2);
        expect(held.where((entry) => entry.owned).length, 1);
        expect(held.where((entry) => entry.shared).length, 1);
        expect(held.map((entry) => entry.entryId).toSet(), {entryId});
      },
    );

    test("is refused by a phrase that does not open the file", () async {
      final Transferring(:his, :hersHolding, :hersExported, :hisImport) =
          await started();
      await hersHolding("Mail");
      his.imports.picked.value = await hersExported();
      expect(
        await hisImport(RecoveryPhrase.mint(Random(99)).text),
        const Transfer.failed("That phrase does not open that file."),
      );
      expect(his.entriesHeld, isEmpty);
    });

    test("is refused by a file that is not an export", () async {
      final Transferring(:ann, :his, :hisImport) = await started();
      his.imports.picked.value = const [3, 1, 4, 1, 5];
      expect(
        await hisImport(ann.phrase.text),
        const Transfer.failed(
          "That file is neither an OwnSecret export nor a KeePass database.",
        ),
      );
    });

    test("does nothing when no file is picked", () async {
      final Transferring(:ann, :hisImport) = await started();
      expect(await hisImport(ann.phrase.text), const Transfer.idle());
    });

    test("leaves the importer able to share what they imported", () async {
      final Transferring(
        :ann,
        :hers,
        :his,
        :hersHolding,
        :hersExported,
        :hisImport,
      ) = await started();
      final entryId = await hersHolding("Mail");
      his.imports.picked.value = await hersExported();
      await hisImport(ann.phrase.text);
      await his.untilListed((listed) => listed.length == 1);
      inviteAsked(his.scope, (entryId: entryId, email: ann.email));
      await hers.untilInvited((waiting) => waiting.length == 1);
      invitationAccepted(hers.scope, entryId);
      final held = await hers.untilListed((listed) => listed.length == 2);
      expect(his.scope.read(invite), const Invite.idle());
      expect(held.where((entry) => entry.owned).length, 1);
      expect(held.where((entry) => entry.shared).length, 1);

      revokeAsked(his.scope, (entryId: entryId, email: ann.email));
      final back = await hers.untilListed((listed) => listed.length == 1);
      expect(back.single.owned, isTrue);
    });
  });
}
