import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/transfer/model/transfer.dart";
import "package:ownsecret/transfer/store/import_secrets.dart";
import "package:ownsecret/transfer/store/transfer.dart";

class TransferMenu extends StatelessWidget {
  const TransferMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final allowed = context.state(accountChanges) is ChangesAllowed;
    return PopupMenuButton<_Act>(
      tooltip: "Export and import",
      onSelected: (act) => _chosen(context, act),
      itemBuilder: (_) => [
        const PopupMenuItem(value: _Act.export, child: Text("Export")),
        PopupMenuItem(
          value: _Act.import,
          enabled: allowed,
          child: const Text("Import"),
        ),
      ],
    );
  }

  void _chosen(BuildContext context, _Act act) {
    final scope = Caffeine.of(context);
    switch (act) {
      case _Act.export:
        exportAsked(scope);
      case _Act.import:
        unawaited(_importing(context));
    }
  }

  Future<void> _importing(BuildContext context) async {
    final scope = Caffeine.of(context);
    final settling = scope
        .stream(transfer)
        .firstWhere((held) => held is! TransferWorking);
    importAsked(scope);
    final picked = await settling;
    if (picked is! TransferNeeding || !context.mounted) {
      return;
    }
    final given = await showDialog<String>(
      context: context,
      builder: (_) => switch (picked.picked) {
        PickedExport() => const _AskForThePhrase(),
        PickedKeepass() => const _AskForThePassword(),
      },
    );
    if (given == null) {
      importAbandoned(scope);
    } else {
      importSecretGiven(scope, given);
    }
  }
}

enum _Act { export, import }

class _AskForThePhrase extends StatelessWidget {
  const _AskForThePhrase();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final typed = context.state(importPhrase);
    return AlertDialog(
      title: const Text("Import an export"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "The twelve words of the recovery phrase that protects the "
            "file, which can be another account's.",
          ),
          const SizedBox(height: 12),
          TextField(
            minLines: 2,
            maxLines: 3,
            autocorrect: false,
            enableSuggestions: false,
            enableIMEPersonalizedLearning: false,
            smartDashesType: SmartDashesType.disabled,
            smartQuotesType: SmartQuotesType.disabled,
            onChanged: (words) => importPhraseTyped(scope, words),
            decoration: const InputDecoration(
              labelText: "Recovery phrase",
              border: OutlineInputBorder(),
            ),
          ),
          if (typed.isNotEmpty && PhraseResult.parse(typed) is PhraseRefused)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text("That is not a recovery phrase."),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("Cancel"),
        ),
        FilledButton(
          onPressed: switch (PhraseResult.parse(typed)) {
            PhraseAccepted() => () => Navigator.of(context).pop(typed),
            PhraseRefused() => null,
          },
          child: const Text("Import"),
        ),
      ],
    );
  }
}

class _AskForThePassword extends StatelessWidget {
  const _AskForThePassword();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final typed = context.state(importPassword);
    return AlertDialog(
      title: const Text("Import a KeePass database"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "The master password of the database. A database that wants a "
            "key file as well cannot be opened here.",
          ),
          const SizedBox(height: 12),
          TextField(
            obscureText: true,
            autofocus: true,
            onChanged: (word) => importPasswordTyped(scope, word),
            onSubmitted: (word) => Navigator.of(context).pop(word),
            decoration: const InputDecoration(
              labelText: "Master password",
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("Cancel"),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(typed),
          child: const Text("Import"),
        ),
      ],
    );
  }
}
