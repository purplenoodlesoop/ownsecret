import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/transfer/model/imported.dart";
import "package:ownsecret/transfer/model/keepass_database.dart";
import "package:ownsecret/transfer/model/keepass_unreadable.dart";

import "fake/fixtures.dart";

extension on List<Imported> {
  Imported named(String name) =>
      firstWhere((entry) => entry.content.name == name);
}

void main() {
  Future<List<Imported>> imported(String name) async {
    final bytes = KeepassFixture.database(name);
    return (await KeepassKind.of(
      bytes,
    )!.read(bytes, KeepassFixture.password)).toList();
  }

  group("what a file says it is", () {
    test("is the shape of KeePass database it is", () {
      expect(
        KeepassKind.of(KeepassFixture.database("sample.kdbx")),
        KeepassKind.kdbx,
      );
      expect(
        KeepassKind.of(KeepassFixture.database("legacy.kdbx")),
        KeepassKind.kdbx,
      );
      expect(
        KeepassKind.of(KeepassFixture.database("sample.kdb")),
        KeepassKind.kdb,
      );
    });

    test("is no KeePass database where it is something else", () {
      expect(KeepassKind.of(const [3, 1, 4, 1, 5]), isNull);
      expect(KeepassKind.of(const <int>[]), isNull);
      expect(KeepassKind.of(List<int>.filled(200, 0)), isNull);
    });
  });

  group("a KDBX database opened by its master KeepassFixture.password", () {
    test("leaves out what it filed away and what has expired", () async {
      final all = await imported("sample.kdbx");
      expect(all.map((entry) => entry.content.name), [
        "Mail",
        "Bare",
        "Payroll",
      ]);
    });

    test("gives each entry the KeePass identity it had", () async {
      final all = await imported("sample.kdbx");
      expect(all.named("Mail").id, "00000000000000000000000000000001");
      expect(all.named("Payroll").id, "00000000000000000000000000000004");
    });

    test("turns its fields into ours in order", () async {
      final all = await imported("sample.kdbx");
      expect(all.named("Mail").content.name, "Mail");
      expect(
        all
            .named("Mail")
            .content
            .fields
            .whereType<EntryText>()
            .map((field) => (field.key, field.value)),
        const [
          ("UserName", "ann"),
          ("Password", "s3cret"),
          ("URL", "https://mail.example.org"),
          ("Notes", "First line\nSecond line"),
          ("Token", "abc123"),
          ("PIN", "4321"),
        ],
      );
    });

    test("leaves the empty fields of an entry out", () async {
      final all = await imported("sample.kdbx");
      expect(all.named("Bare").content.fields, isEmpty);
      expect(
        all.named("Payroll").content.fields.map((field) => field.key),
        const ["UserName", "Password"],
      );
    });
  });

  group("a KDBX 3 database", () {
    test("reads as the newer shape does", () async {
      final all = await imported("legacy.kdbx");
      expect(all.map((entry) => entry.content.name), [
        "Mail",
        "Bare",
        "Payroll",
      ]);
      expect(
        all
            .named("Mail")
            .content
            .fields
            .whereType<EntryText>()
            .map((field) => field.value),
        const [
          "ann",
          "s3cret",
          "https://mail.example.org",
          "First line\nSecond line",
        ],
      );
    });
  });

  group("a KeePass 1 database", () {
    test("leaves out what has expired and what is no entry", () async {
      final all = await imported("sample.kdb");
      expect(all.map((entry) => entry.content.name), [
        "Mail",
        "Bare",
        "Payroll",
      ]);
    });

    test("gives each entry the KeePass identity it had", () async {
      final all = await imported("sample.kdb");
      expect(all.named("Mail").id, "6b64622d656e7472792d6d61696c3031");
    });

    test("turns its fields into ours in order", () async {
      final all = await imported("sample.kdb");
      expect(
        all
            .named("Mail")
            .content
            .fields
            .whereType<EntryText>()
            .map((field) => (field.key, field.value)),
        const [
          ("UserName", "ann"),
          ("Password", "s3cret"),
          ("URL", "https://mail.example.org"),
          ("Notes", "First line\nSecond line"),
        ],
      );
      expect(all.named("Bare").content.fields, isEmpty);
    });
  });

  group("a database torn in half", () {
    test("is refused, and says so", () async {
      final torn = KeepassFixture.database("sample.kdb").sublist(0, 400);
      await expectLater(
        KeepassKind.of(torn)!.read(torn, KeepassFixture.password),
        throwsA(
          isA<KeepassUnreadable>().having(
            (failure) => failure.reason,
            "reason",
            KeepassUnreadable.unreadable,
          ),
        ),
      );
    });
  });

  group("a database a KeepassFixture.password alone does not open", () {
    test("is refused, and says so", () async {
      for (final name in const ["sample.kdbx", "legacy.kdbx", "sample.kdb"]) {
        final bytes = KeepassFixture.database(name);
        await expectLater(
          KeepassKind.of(bytes)!.read(bytes, "sesame"),
          throwsA(
            isA<KeepassUnreadable>().having(
              (failure) => failure.reason,
              "reason",
              KeepassUnreadable.wrongPassword,
            ),
          ),
        );
      }
    });
  });
}
