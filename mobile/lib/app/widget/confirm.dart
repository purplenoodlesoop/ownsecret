import "package:flutter/material.dart";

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
      await showDialog<bool>(
        context: context,
        builder: (_) => Confirm(title: title, question: question, act: act),
      ) ??
      false;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(title),
    content: Text(question),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(false),
        child: const Text("Cancel"),
      ),
      FilledButton(
        onPressed: () => Navigator.of(context).pop(true),
        child: Text(act),
      ),
    ],
  );
}
