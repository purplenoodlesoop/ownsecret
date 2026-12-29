import "package:flutter/material.dart";
import "package:ownsecret/app/motion.dart";
import "package:ownsecret/app/theme.dart";

typedef Labelled = Widget Function(String label);

class Said extends StatefulWidget {
  const Said({required this.saying, required this.builder, super.key});

  final String saying;

  final Widget Function(BuildContext context, Labelled label, VoidCallback say)
  builder;

  @override
  State<Said> createState() => _SaidState();
}

class _SaidState extends State<Said> with SingleTickerProviderStateMixin {
  late final _said = AnimationController(
    vsync: this,
    duration: Motion.said.length,
    animationBehavior: AnimationBehavior.preserve,
  );

  @override
  void dispose() {
    _said.dispose();
    super.dispose();
  }

  void _say() {
    if (mounted) {
      _said.forward(from: 0).ignore();
    }
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, _labelled, _say);

  Widget _labelled(String label) => AnimatedBuilder(
    animation: _said,
    builder: (context, _) {
      final words = Theme.of(context).textTheme.bodySmall;
      return Semantics(
        liveRegion: _said.isAnimating,
        child: _said.isAnimating
            ? Text(
                widget.saying,
                style: words?.copyWith(
                  color: Appearance.of(context).said,
                  fontWeight: FontWeight.w500,
                ),
              )
            : Text(label, style: words),
      );
    },
  );
}
