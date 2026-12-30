import "package:flutter/material.dart";
import "package:ownsecret/app/motion.dart";
import "package:ownsecret/app/theme.dart";

class TouchCard extends StatefulWidget {
  const TouchCard({
    required this.child,
    this.onTap,
    this.does,
    this.colour,
    this.rounding = Rounding.card,
    this.padding = const EdgeInsets.all(16),
    this.elevation = 0,
    this.focusNode,
    super.key,
  });

  final Widget child;

  final VoidCallback? onTap;

  final String? does;

  final Color? colour;

  final Rounding rounding;

  final EdgeInsetsGeometry padding;

  final double elevation;

  final FocusNode? focusNode;

  @override
  State<TouchCard> createState() => _TouchCardState();
}

class _TouchCardState extends State<TouchCard> {
  static const _pressed = 0.975;

  final _states = WidgetStatesController();

  @override
  void dispose() {
    _states.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final look = Appearance.of(context);
    return ListenableBuilder(
      listenable: _states,
      builder: (context, child) => AnimatedScale(
        scale:
            widget.onTap != null &&
                _states.value.contains(WidgetState.pressed) &&
                Motion.isWanted(context)
            ? _pressed
            : 1,
        duration: Motion.touch.lengthIn(context),
        curve: Motion.curve,
        child: Card(
          color: widget.colour ?? look.card,
          elevation: widget.elevation,
          shadowColor: look.shadow,
          surfaceTintColor: Colors.transparent,
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: widget.rounding.all,
            side: _states.value.contains(WidgetState.focused)
                ? FocusRing.side
                : BorderSide.none,
          ),
          child: child,
        ),
      ),
      child: switch (widget.onTap) {
        null => _Inside(card: widget),
        final VoidCallback act => Semantics(
          button: true,
          onTapHint: widget.does,
          child: InkWell(
            statesController: _states,
            focusNode: widget.focusNode,
            onTap: act,
            splashFactory: NoSplash.splashFactory,
            child: _Inside(card: widget),
          ),
        ),
      },
    );
  }
}

class _Inside extends StatelessWidget {
  const _Inside({required this.card});

  final TouchCard card;

  @override
  Widget build(BuildContext context) =>
      Padding(padding: card.padding, child: card.child);
}

extension FocusRing on WidgetState {
  static const side = BorderSide(color: Appearance.seed, width: 3);

  static WidgetStateProperty<BorderSide?> get property =>
      WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.focused) ? side : null,
      );
}
