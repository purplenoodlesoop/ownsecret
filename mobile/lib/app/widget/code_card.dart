import "package:flutter/material.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/touch_card.dart";

class CodeCard extends StatelessWidget {
  const CodeCard(this.code, {super.key});

  final String code;

  @override
  Widget build(BuildContext context) => Spaced(
    child: TouchCard(
      rounding: Rounding.head,
      padding: const EdgeInsets.symmetric(vertical: 34, horizontal: 16),
      child: Center(
        child: FittedBox(
          child: Text(code, style: Theme.of(context).textTheme.displaySmall),
        ),
      ),
    ),
  );
}
