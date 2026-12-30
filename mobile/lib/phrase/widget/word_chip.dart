import "package:flutter/material.dart";
import "package:ownsecret/app/motion.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/touch_card.dart";

enum ChipSize {
  gathered(EdgeInsets.fromLTRB(13, 11, 15, 11)),
  shown(EdgeInsets.fromLTRB(16, 13, 20, 13));

  const ChipSize(this.inside);

  final EdgeInsets inside;
}

class WordChip extends StatelessWidget {
  const WordChip({
    required this.place,
    required this.word,
    this.size = ChipSize.gathered,
    this.isStrange = false,
    this.isOpen = false,
    this.focusNode,
    this.onTap,
    super.key,
  });

  final int place;

  final String word;

  final ChipSize size;

  final bool isStrange;

  final bool isOpen;

  final FocusNode? focusNode;

  final VoidCallback? onTap;

  static const _from = 0.7;

  String get _shown => switch (this) {
    WordChip(isOpen: true) => "…",
    WordChip(isStrange: true) => "$word?",
    _ => word,
  };

  @override
  Widget build(BuildContext context) {
    final look = Appearance.of(context);
    final flavour = look.flavourAt(FlavourHue.hueAt(place));
    final (ground, ink, soft) = switch (this) {
      WordChip(isOpen: true) => (look.hush, look.ink, look.ink),
      WordChip(isStrange: true) => (look.onWrong, look.wrong, look.wrong),
      _ => (flavour.ground, flavour.ink, flavour.soft),
    };
    final words = Theme.of(context).textTheme;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: _from, end: 1),
      duration: Motion.touch.lengthIn(context),
      curve: Motion.curve,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: TouchCard(
        colour: ground,
        rounding: Rounding.dock,
        padding: size.inside,
        focusNode: focusNode,
        onTap: onTap,
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: "${place + 1}",
                style: words.bodySmall?.copyWith(color: soft),
              ),
              TextSpan(text: "  $_shown"),
            ],
          ),
          style: switch (size) {
            ChipSize.gathered => words.titleMedium,
            ChipSize.shown => words.titleLarge,
          }?.copyWith(color: ink),
        ),
      ),
    );
  }
}
