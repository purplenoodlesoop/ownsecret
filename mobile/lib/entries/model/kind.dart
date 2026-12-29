import "dart:math";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/generator/model/recipe.dart";

enum EntryKind {
  login(
    title: "A login",
    named: "New login",
    said: "User name, password, website",
  ),
  card(title: "A card", named: "New card", said: "Number, date, code"),
  note(
    title: "A note",
    named: "New note",
    said: "Anything you’d rather not lose",
  ),
  other(
    title: "Something else",
    named: "Something new",
    said: "Fields with names of your own",
  );

  const EntryKind({
    required this.title,
    required this.named,
    required this.said,
  });

  static const passwordKey = "Password";

  final String title;

  final String named;

  final String said;

  static EntryKind of(String? name) =>
      values.where((kind) => kind.name == name).firstOrNull ?? other;

  EntryContent content(Random random) => switch (this) {
    login => EntryContent(
      fields: IListConst([
        const EntryField(key: "Website", shown: true),
        const EntryField(key: "User name", shown: true),
        EntryField(key: passwordKey, value: const Recipe().generate(random)),
      ]),
    ),
    card => const EntryContent(
      fields: IListConst([
        EntryField(key: "Number"),
        EntryField(key: "Valid until", shown: true),
        EntryField(key: "Code"),
      ]),
    ),
    note => const EntryContent(fields: IListConst([EntryField(key: "Note")])),
    other => EntryContent.blank,
  };
}
