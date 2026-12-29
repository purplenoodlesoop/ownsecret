import "package:flutter/material.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/touch_card.dart";

class Dock extends StatelessWidget {
  const Dock({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final ground = Appearance.of(context).ground;
    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, 0.45],
                  colors: [ground.withValues(alpha: 0), ground],
                ),
              ),
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: Space.column.size),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  Space.edge.size,
                  Space.section.size,
                  Space.edge.size,
                  Space.edge.size,
                ),
                child: Row(spacing: Space.dock.size, children: children),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

enum Weight { quiet, leading }

class RoundButton extends StatelessWidget {
  const RoundButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.weight = Weight.quiet,
    super.key,
  });

  const RoundButton.close({required this.onPressed, super.key})
    : icon = Icons.close_rounded,
      tooltip = "Close",
      weight = Weight.quiet;

  final IconData icon;

  final String tooltip;

  final VoidCallback? onPressed;

  final Weight weight;

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: onPressed,
    icon: Icon(icon),
    tooltip: tooltip,
    iconSize: 25,
    style: weight
        .drawn(Appearance.of(context))
        .copyWith(
          fixedSize: WidgetStatePropertyAll(Size.square(Space.control.size)),
          shape: const WidgetStatePropertyAll(CircleBorder()),
        ),
  );
}

class PillButton extends StatelessWidget {
  const PillButton({
    required this.label,
    required this.onPressed,
    this.weight = Weight.quiet,
    super.key,
  });

  final String label;

  final VoidCallback? onPressed;

  final Weight weight;

  @override
  Widget build(BuildContext context) => Expanded(
    child: FilledButton(
      onPressed: onPressed,
      style: weight
          .drawn(Appearance.of(context))
          .copyWith(
            minimumSize: WidgetStatePropertyAll(
              Size(Space.control.size, Space.control.size),
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: Rounding.dock.all),
            ),
            textStyle: WidgetStatePropertyAll(
              Theme.of(context).textTheme.labelLarge,
            ),
          ),
      child: Text(label, textAlign: TextAlign.center),
    ),
  );
}

class QuietButton extends StatelessWidget {
  const QuietButton({required this.label, required this.onPressed, super.key});

  final String label;

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Center(
    child: TextButton(onPressed: onPressed, child: Text(label)),
  );
}

extension on Weight {
  static const _raised = 6.0;

  static const _faded = 0.45;

  ButtonStyle drawn(Appearance look) {
    final (ground, ink) = switch (this) {
      Weight.quiet => (look.card, look.ink),
      Weight.leading => (Appearance.seed, Appearance.onSeed),
    };
    return ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled) ? look.hush : ground,
      ),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? look.ink.withValues(alpha: _faded)
            : ink,
      ),
      elevation: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled) ? 0 : _raised,
      ),
      shadowColor: WidgetStatePropertyAll(look.shadow),
      side: FocusRing.property,
    );
  }
}
