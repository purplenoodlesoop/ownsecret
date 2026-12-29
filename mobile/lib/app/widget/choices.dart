import "package:flutter/material.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/sheet.dart";

typedef Choice<T> = ({
  T value,
  IconData icon,
  String name,
  String? under,
  bool isOffered,
});

class Choices<T> extends StatelessWidget {
  const Choices({required this.title, required this.offered, super.key});

  final String title;

  final List<Choice<T>> offered;

  static Future<T?> ask<T>(
    BuildContext context, {
    required String title,
    required List<Choice<T>> offered,
  }) => Sheet.show<T>(context, Choices<T>(title: title, offered: offered));

  @override
  Widget build(BuildContext context) => Sheet(
    title: title,
    children: [
      for (final one in offered)
        WideCard(
          icon: one.icon,
          name: one.name,
          under: one.under,
          isOffered: one.isOffered,
          onTap: () => Navigator.of(context).pop(one.value),
        ),
    ],
  );
}
