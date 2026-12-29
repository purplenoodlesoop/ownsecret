import "dart:math";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/foundation.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/transfer/model/export_file.dart";
import "package:ownsecret/transfer/model/exporting.dart";
import "package:ownsecret/transfer/model/imported.dart";
import "package:ownsecret/transfer/model/reading.dart";
import "package:ownsecret/transfer/model/target.dart";

import "fake/fixtures.dart";

void main() {
  const cipher = Cipher(LatticeLibrary());
  final phrase = RecoveryPhrase.mint(Random(11));

  Future<ExportFile> exported({bool formerly = false}) async {
    final secrets = await cipher.accountSecretsOf(phrase);
    return cipher.exported(
      formerly ? secrets.former.identity : secrets.identity,
      [
        Fixture.entry(entryId: "a", name: "Mail"),
        Fixture.entry(entryId: "b", listedAtMillis: 2),
      ],
    );
  }

  group("an export", () {
    test("comes back exactly as it went in", () async {
      final file = await exported();
      expect(ExportFile.read(file.bytes), file);
    });

    for (final formerly in [false, true]) {
      test("opens with the phrase and no other, of the "
          "${formerly ? "former" : "present"} form", () async {
        final file = ExportFile.read(
          (await exported(formerly: formerly)).bytes,
        )!;
        expect(file.isFormer, formerly);
        final opened = await Reading.ofExport(cipher, file, phrase.text);
        expect((opened as ReadingOpened).entries.map((entry) => entry.id), [
          "a",
          "b",
        ]);
        expect(
          await Reading.ofExport(
            cipher,
            file,
            RecoveryPhrase.mint(Random(12)).text,
          ),
          isA<ReadingRefused>(),
        );
      });
    }

    test("carries none of the ciphertext the server holds", () async {
      final file = await exported();
      expect(file.entries.first.sealedContent, isNot(Bytes.of(const [1])));
      expect(file.entries.first.sealedEntryKey, isNot(Bytes.of(const [2])));
    });

    test("is named for the moment it was written", () {
      expect(
        ExportFile.nameAt(DateTime.utc(2026, 9, 17, 14, 3, 9)),
        "ownsecret-20260917-140309.json",
      );
    });
  });

  group("a file that is not an export", () {
    test("is refused when it is not JSON at all", () {
      expect(ExportFile.read(const [3, 1, 4, 1, 5]), isNull);
    });

    test("is refused when it does not say it is one", () {
      expect(
        ExportFile.read((const ExportFile(format: "something else")).bytes),
        isNull,
      );
    });
  });

  group("what an import would collide with", () {
    final coming = [
      for (final name in const ["a", "b"])
        (id: name, content: EntryContent(name: name)),
    ].toIList();

    ImportStanding against(Iterable<VaultEntry> held) =>
        coming.against(Entries.read(entries: Entries.inListOrder(held)));

    test("is nothing where the account holds none of it", () {
      expect(coming.against(const Entries.reading()).missing, coming);
      final standing = against([Fixture.entry(entryId: "c")]);
      expect(standing.clashes, isFalse);
      expect(standing.missing, coming);
    });

    test("is an entry it owns that reads another way", () {
      expect(
        against([Fixture.entry(entryId: "b", name: "other")]).clashes,
        isTrue,
      );
    });

    test("is not an entry an import left there before it stopped", () {
      final standing = against([Fixture.entry(entryId: "b", name: "b")]);
      expect(standing.clashes, isFalse);
      expect(standing.missing.map((entry) => entry.id), ["a"]);
    });

    test("is not an entry it has only been shared", () {
      final standing = against([Fixture.entry(entryId: "b", shared: true)]);
      expect(standing.clashes, isFalse);
      expect(standing.missing, coming);
    });
  });

  group("where an export is handed over", () {
    test("is the platform's own share sheet where it has one", () {
      expect(PlatformExportTarget.hasShareSheet(TargetPlatform.iOS), isTrue);
      expect(
        PlatformExportTarget.hasShareSheet(TargetPlatform.android),
        isTrue,
      );
      expect(PlatformExportTarget.hasShareSheet(TargetPlatform.macOS), isTrue);
    });

    test("is a save dialog where the platform has none", () {
      expect(PlatformExportTarget.hasShareSheet(TargetPlatform.linux), isFalse);
    });
  });
}
