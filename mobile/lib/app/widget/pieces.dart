import "package:flutter/material.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/touch_card.dart";

class Spaced extends StatelessWidget {
  const Spaced({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: Space.between.size),
    child: child,
  );
}

class SectionName extends StatelessWidget {
  const SectionName(this.said, {this.isFirst = false, super.key});

  final String said;

  final bool isFirst;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(8, isFirst ? 0 : Space.section.size, 8, 10),
    child: Semantics(
      header: true,
      child: Text(said, style: Theme.of(context).textTheme.titleSmall),
    ),
  );
}

class Remark extends StatelessWidget {
  const Remark(this.said, {super.key});

  final String said;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(8, 8, 8, 14),
    child: Text(
      said,
      style: Theme.of(context).textTheme.bodySmall
          ?.copyWith(fontSize: 15, height: 1.45),
    ),
  );
}

class IconTile extends StatelessWidget {
  const IconTile(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final look = Appearance.of(context);
    return Tile(
      colour: look.hush,
      child: Icon(icon, color: look.ink, size: 24),
    );
  }
}

class Tile extends StatelessWidget {
  const Tile({
    required this.colour,
    required this.child,
    this.size = Space.tile,
    this.rounding = Rounding.tile,
    super.key,
  });

  final Color colour;

  final Widget child;

  final Space size;

  final Rounding rounding;

  @override
  Widget build(BuildContext context) => Container(
    width: size.size,
    height: size.size,
    alignment: Alignment.center,
    decoration: BoxDecoration(color: colour, borderRadius: rounding.all),
    child: child,
  );
}

class NamedRow extends StatelessWidget {
  const NamedRow({
    required this.leading,
    required this.name,
    this.under,
    this.trailing = const [],
    super.key,
  });

  final Widget leading;

  final Widget name;

  final Widget? under;

  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) {
    final words = Theme.of(context).textTheme;
    return Row(
      spacing: Space.row.size,
      children: [
        leading,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DefaultTextStyle.merge(style: words.titleMedium, child: name),
              if (under case final said?)
                DefaultTextStyle.merge(style: words.bodySmall, child: said),
            ],
          ),
        ),
        ...trailing,
      ],
    );
  }
}

class WideCard extends StatelessWidget {
  const WideCard({
    required this.icon,
    required this.name,
    this.under,
    this.trailing = const [],
    this.onTap,
    this.isOffered = true,
    super.key,
  });

  final IconData icon;

  final String name;

  final String? under;

  final List<Widget> trailing;

  final VoidCallback? onTap;

  final bool isOffered;

  static const _faded = 0.45;

  @override
  Widget build(BuildContext context) => Spaced(
    child: Semantics(
      button: isOffered ? null : true,
      enabled: isOffered ? null : false,
      child: Opacity(
        opacity: isOffered ? 1 : _faded,
        child: TouchCard(
          onTap: isOffered ? onTap : null,
          padding: EdgeInsets.all(Space.inside.size),
          child: NamedRow(
            leading: IconTile(icon),
            name: Text(name),
            under: switch (under) {
              null => null,
              final String said => Text(said),
            },
            trailing: trailing,
          ),
        ),
      ),
    ),
  );
}

class SoftButton extends StatelessWidget {
  const SoftButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    super.key,
  });

  final IconData icon;

  final String tooltip;

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final look = Appearance.of(context);
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon),
      tooltip: tooltip,
      iconSize: 22,
      style: ButtonStyle(
        fixedSize: WidgetStatePropertyAll(Size.square(Space.tile.size)),
        backgroundColor: WidgetStatePropertyAll(look.hush),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? look.ink.withValues(alpha: 0.38)
              : look.ink,
        ),
        side: FocusRing.property,
      ),
    );
  }
}
