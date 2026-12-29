import "package:flutter/material.dart";

class ShareDigits extends StatelessWidget {
  const ShareDigits({required this.digits, super.key});

  final String digits;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 4),
    child: Wrap(
      children: [
        const Text("Digits "),
        Text(
          digits,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(letterSpacing: 2),
        ),
      ],
    ),
  );
}
