import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/transfer/model/keepass_unreadable.dart";
import "package:ownsecret/transfer/model/transfer.dart";
import "package:ownsecret/transfer/store/transfer.dart";

import "fake/entries.dart";
import "fake/fixtures.dart";
import "fake/steps.dart";
import "fake/transferring.dart";

void main() {
  Future<Transferring> started() async {
    final given = await Transferring.start();
    addTearDown(given.harness.stop);
    return given;
  }

  group("a KeePass database through that same control", () {
    Future<Transfer> hisPick(Transferring given, String name) {
      final Transferring(:his, :settled) = given;
      his.imports.picked.value = KeepassFixture.database(name);
      return settled(his, () => importAsked(his.scope));
    }

    Future<Transfer> hisKeepassImport(
      Transferring given,
      String name, [
      String secret = KeepassFixture.password,
    ]) {
      final Transferring(:his, :hisImport) = given;
      his.imports.picked.value = KeepassFixture.database(name);
      return hisImport(secret);
    }

    test(
      "is what the control asks a master KeepassFixture.password for",
      () async {
        final given = await started();
        final Transferring(:his) = given;
        expect(await hisPick(given, "sample.kdbx"), isA<TransferNeeding>());
        expect(
          (his.scope.read(transfer) as TransferNeeding).picked,
          isA<PickedKeepass>(),
        );
        importAbandoned(his.scope);
      },
    );

    test("leaves an export asking for the phrase that protects it", () async {
      final Transferring(:his, :hersHolding, :settled, :hersExported) =
          await started();
      await hersHolding("Mail");
      his.imports.picked.value = await hersExported();
      expect(
        await settled(his, () => importAsked(his.scope)),
        isA<TransferNeeding>(),
      );
      expect(
        (his.scope.read(transfer) as TransferNeeding).picked,
        isA<PickedExport>(),
      );
      importAbandoned(his.scope);
    });

    test("lands its entries at the end of the list", () async {
      final given = await started();
      final Transferring(:bob, :his) = given;
      await his.saved("His own".named("Username", "bob"), 21);
      expect(
        await hisKeepassImport(given, "sample.kdbx"),
        const Transfer.done("3 entries imported."),
      );
      final held = await his.untilListed((listed) => listed.length == 4);
      expect(held.map((entry) => entry.content.name), [
        "His own",
        "Mail",
        "Bare",
        "Payroll",
      ]);
      expect(held.every((entry) => entry.owned), isTrue);
      expect(held[1].content.fields.map((field) => field.key), const [
        "UserName",
        "Password",
        "URL",
        "Notes",
        "Token",
        "PIN",
      ]);
    });

    test("does the same when it is the older shape", () async {
      final given = await started();
      final Transferring(:his) = given;
      expect(
        await hisKeepassImport(given, "sample.kdb"),
        const Transfer.done("3 entries imported."),
      );
      final held = await his.untilListed((listed) => listed.length == 3);
      expect(held.map((entry) => entry.content.name), [
        "Mail",
        "Bare",
        "Payroll",
      ]);
    });

    test("imports nothing the second time, and says why", () async {
      final given = await started();
      final Transferring(:his) = given;
      await hisKeepassImport(given, "sample.kdbx");
      await his.untilListed((listed) => listed.length == 3);
      expect(
        await hisKeepassImport(given, "sample.kdbx"),
        const Transfer.failed(
          "That file holds an entry this account already owns. "
          "Nothing was imported.",
        ),
      );
      expect(his.entriesHeld.length, 3);
    });

    test(
      "imports nothing under a KeepassFixture.password that does not open it",
      () async {
        final given = await started();
        final Transferring(:his) = given;
        expect(
          await hisKeepassImport(given, "sample.kdbx", "sesame"),
          const Transfer.failed(KeepassUnreadable.wrongPassword),
        );
        expect(his.entriesHeld, isEmpty);
      },
    );
  });
}
