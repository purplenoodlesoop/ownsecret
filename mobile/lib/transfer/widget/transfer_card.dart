import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/choices.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/sheet.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/transfer/model/transfer.dart";
import "package:ownsecret/transfer/store/transfer.dart";
import "package:ownsecret/transfer/widget/import_sheets.dart";

class TransferCard extends StatelessWidget {
  const TransferCard({super.key});

  @override
  Widget build(BuildContext context) => WideCard(
    icon: Icons.download_rounded,
    name: "Bring in, take out",
    under: "KeePass, or a sealed copy",
    onTap: () => unawaited(_choosing(context)),
  );

  Future<void> _choosing(BuildContext context) async {
    final scope = Caffeine.of(context);
    final act = await Choices.ask<_Act>(
      context,
      title: "Bring in, take out",
      offered: [
        (
          value: _Act.import,
          icon: Icons.download_rounded,
          name: "Import",
          under: "A KeePass database, or an export",
          isOffered: scope.read(accountChanges) is ChangesAllowed,
        ),
        (
          value: _Act.export,
          icon: Icons.upload_rounded,
          name: "Export",
          under: "One file that only the twelve words open",
          isOffered: true,
        ),
      ],
    );
    switch (act) {
      case _Act.export:
        exportAsked(scope);
      case _Act.import when context.mounted:
        await _importing(context);
      case _Act.import || null:
        return;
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
    final given = await Sheet.show<String>(context, switch (picked.picked) {
      PickedExport() => const AskForThePhrase(),
      PickedKeepass() => const AskForThePassword(),
    });
    if (given == null) {
      importAbandoned(scope);
    } else {
      importSecretGiven(scope, given);
    }
  }
}

enum _Act { export, import }
