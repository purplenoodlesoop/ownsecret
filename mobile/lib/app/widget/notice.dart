import "package:flutter/material.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/touch_card.dart";

class Notice extends StatelessWidget {
  const Notice({
    super.key,
    required this.message,
    this.tone = NoticeTone.plain,
    this.onForgotten,
    this.onTap,
  });

  final String message;

  final NoticeTone tone;

  final VoidCallback? onForgotten;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final look = Appearance.of(context);
    final (ground, ink) = switch (tone) {
      NoticeTone.plain => (look.hush, look.ink),
      NoticeTone.wrong => (look.wrong, look.onWrong),
    };
    return Spaced(
      child: Semantics(
        liveRegion: true,
        child: TouchCard(
          colour: ground,
          onTap: onTap,
          padding: const EdgeInsets.fromLTRB(20, 10, 10, 10),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    message,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: ink, fontSize: 15.5),
                  ),
                ),
                if (onForgotten case final forgotten?)
                  IconButton(
                    onPressed: forgotten,
                    icon: const Icon(Icons.close_rounded),
                    color: ink,
                    tooltip: "Dismiss",
                  )
                else if (onTap != null)
                  Icon(Icons.chevron_right_rounded, color: ink),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum NoticeTone { plain, wrong }
