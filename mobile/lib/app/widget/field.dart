import "package:flutter/material.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/pieces.dart";

class TypedField extends StatelessWidget {
  const TypedField({
    required this.label,
    required this.initial,
    required this.onTyped,
    this.hint,
    this.trailing = const [],
    this.keyboard,
    this.isLong = false,
    super.key,
  });

  final String label;

  final String initial;

  final void Function(String) onTyped;

  final String? hint;

  final List<Widget> trailing;

  final TextInputType? keyboard;

  final bool isLong;

  @override
  Widget build(BuildContext context) => FieldCard(
    trailing: trailing,
    child: TextFormField(
      initialValue: initial,
      autocorrect: false,
      enableSuggestions: false,
      enableIMEPersonalizedLearning: false,
      smartDashesType: SmartDashesType.disabled,
      smartQuotesType: SmartQuotesType.disabled,
      keyboardType: keyboard,
      maxLines: isLong ? null : 1,
      textInputAction: TextInputAction.done,
      scrollPadding: FieldLook.scrollPadding(context),
      style: Theme.of(context).textTheme.labelMedium,
      decoration: FieldLook.of(context, label: label, hint: hint),
      onChanged: onTyped,
    ),
  );
}

class FieldCard extends StatelessWidget {
  const FieldCard({required this.child, this.trailing = const [], super.key});

  final Widget child;

  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) => Spaced(
    child: Card(
      color: Appearance.of(context).card,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: Rounding.card.all),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 13, 16, 13),
        child: Row(
          spacing: Space.between.size,
          children: [
            Expanded(child: child),
            ...trailing,
          ],
        ),
      ),
    ),
  );
}

extension FieldLook on InputDecoration {
  static const _floatingScale = 0.75;

  static EdgeInsets scrollPadding(BuildContext context) =>
      EdgeInsets.fromLTRB(20, 20, 20, CardPage.underDock(context));

  static InputDecoration of(
    BuildContext context, {
    required String label,
    String? hint,
    Widget? suffix,
  }) {
    final words = Theme.of(context).textTheme;
    final soft = Appearance.of(context).soft;
    return InputDecoration(
      labelText: label,
      hintText: hint,
      suffixIcon: suffix,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      border: InputBorder.none,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      floatingLabelStyle: words.bodySmall?.copyWith(
        color: soft,
        fontSize: Lettering.under.size / _floatingScale,
      ),
      hintStyle: words.labelMedium?.copyWith(color: soft),
    );
  }
}

class Named extends StatelessWidget {
  const Named(this.name, {required this.child, super.key});

  final String name;

  final Widget child;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(label: name, child: child),
  );
}
