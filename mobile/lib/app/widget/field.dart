import "package:flutter/material.dart";

class TypedField extends StatelessWidget {
  const TypedField({
    required this.label,
    required this.initial,
    required this.onTyped,
    this.hint,
    super.key,
  });

  final String label;

  final String initial;

  final void Function(String) onTyped;

  final String? hint;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: TextFormField(
      initialValue: initial,
      autocorrect: false,
      enableSuggestions: false,
      enableIMEPersonalizedLearning: false,
      smartDashesType: SmartDashesType.disabled,
      smartQuotesType: SmartQuotesType.disabled,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: const OutlineInputBorder(),
      ),
      onChanged: onTyped,
    ),
  );
}
