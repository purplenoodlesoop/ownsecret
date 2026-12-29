import "package:flutter/material.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/sheet.dart";

class Confirm extends StatelessWidget {
  const Confirm({
    super.key,
    required this.title,
    required this.question,
    required this.act,
  });

  final String title;

  final String question;

  final String act;

  static Future<bool> ask(
    BuildContext context, {
    required String title,
    required String question,
    required String act,
  }) async =>
      await Sheet.show<bool>(
        context,
        Confirm(title: title, question: question, act: act),
      ) ??
      false;

  @override
  Widget build(BuildContext context) => Sheet(
    title: title,
    actions: [
      PillButton(
        label: "Cancel",
        onPressed: () => Navigator.of(context).pop(false),
      ),
      PillButton(
        label: act,
        weight: Weight.leading,
        onPressed: () => Navigator.of(context).pop(true),
      ),
    ],
    children: [SheetText(question)],
  );
}
