import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/app/widget/sheet.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/transfer/store/import_secrets.dart";
import "package:ownsecret/transfer/store/transfer.dart";

class AskForThePhrase extends StatelessWidget {
  const AskForThePhrase({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final typed = context.state(importPhrase);
    return Sheet(
      title: "Import an export",
      actions: [
        PillButton(
          label: "Cancel",
          onPressed: () => Navigator.of(context).pop(),
        ),
        PillButton(
          label: "Import",
          weight: Weight.leading,
          onPressed: switch (PhraseResult.parse(typed)) {
            PhraseAccepted() => () => Navigator.of(context).pop(typed),
            PhraseRefused() => null,
          },
        ),
      ],
      children: [
        const SheetText(
          "The twelve words of the recovery phrase that protects the "
          "file, which can be another account's.",
        ),
        TypedField(
          label: "Recovery phrase",
          initial: "",
          isLong: true,
          onTyped: (words) => importPhraseTyped(scope, words),
        ),
        if (typed.isNotEmpty && PhraseResult.parse(typed) is PhraseRefused)
          const Reason("That is not a recovery phrase."),
      ],
    );
  }
}

class AskForThePassword extends StatelessWidget {
  const AskForThePassword({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final typed = context.state(importPassword);
    return Sheet(
      title: "Import a KeePass database",
      actions: [
        PillButton(
          label: "Cancel",
          onPressed: () => Navigator.of(context).pop(),
        ),
        PillButton(
          label: "Import",
          weight: Weight.leading,
          onPressed: () => Navigator.of(context).pop(typed),
        ),
      ],
      children: [
        const SheetText(
          "The master password of the database. A database that wants a "
          "key file as well cannot be opened here.",
        ),
        FieldCard(
          child: TextField(
            obscureText: true,
            autofocus: true,
            style: Theme.of(context).textTheme.labelMedium,
            onChanged: (word) => importPasswordTyped(scope, word),
            onSubmitted: (word) => Navigator.of(context).pop(word),
            decoration: FieldLook.of(context, label: "Master password"),
          ),
        ),
      ],
    );
  }
}
