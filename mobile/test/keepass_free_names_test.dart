import "package:flutter_test/flutter_test.dart";
import "package:kpasslib/kpasslib.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/transfer/model/keepass_database.dart";

void main() {
  const secret = "abcd-efgh-jkmn-pqrs-tuvw";

  Future<List<int>> exported(Map<String, String> fields) {
    final database = KdbxDatabase.create(
      credentials: KdbxCredentials(password: ProtectedData.fromString(secret)),
      name: "Passwords",
    );
    final entry = KdbxEntry.create(
      id: KdbxUuid.fromBytes(List.filled(16, 7)),
      meta: database.meta,
      parent: database.root,
    );
    for (final field in fields.entries) {
      entry.fields[field.key] = KdbxTextField.fromText(
        text: field.value,
        protected: field.key != "Title",
      );
    }
    database.root.entries.add(entry);
    return database.save();
  }

  Future<EntryContent> imported(Map<String, String> fields) async {
    final bytes = await exported(fields);
    return (await KeepassKind.of(bytes)!.read(bytes, secret)).single.content;
  }

  test("an entry whose fields are named freely comes with the login first and "
      "in the open, and everything that may be a secret hidden", () async {
    final content = await imported(const {
      "Title": "Bank",
      "PIN": "1234",
      "Password": "p<&>",
      "Login": "ann",
      "Login (2)": "second",
      "E-mail": "ann@example.org",
      "Сайт": "bank.example.org",
      "Пароль": "hidden",
      "Field": "unnamed",
    });
    expect(content.name, "Bank");
    expect(
      content.fields.whereType<EntryText>().map(
        (field) => (field.key, field.value, field.shown),
      ),
      const [
        ("Login", "ann", true),
        ("Login (2)", "second", true),
        ("E-mail", "ann@example.org", true),
        ("Password", "p<&>", false),
        ("PIN", "1234", false),
        ("Сайт", "bank.example.org", true),
        ("Пароль", "hidden", false),
        ("Field", "unnamed", false),
      ],
    );
  });

  test("a login of several lines is hidden, since it holds more than a "
      "login", () async {
    final content = await imported(const {
      "Title": "Bank",
      "Login": "ann\nsecret",
    });
    expect((content.fields.single as EntryText).shown, isFalse);
  });
}
