import "package:flutter/material.dart";

class Notice extends StatelessWidget {
  const Notice({
    super.key,
    required this.message,
    this.tone = NoticeTone.plain,
    this.onForgotten,
  });

  final String message;

  final NoticeTone tone;

  final VoidCallback? onForgotten;

  @override
  Widget build(BuildContext context) {
    final colours = Theme.of(context).colorScheme;
    final (background, ink) = switch (tone) {
      NoticeTone.plain => (colours.surfaceContainerHigh, colours.onSurface),
      NoticeTone.wrong => (colours.errorContainer, colours.onErrorContainer),
    };
    return Container(
      width: double.infinity,
      color: background,
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(message, style: TextStyle(color: ink)),
          ),
          if (onForgotten case final forgotten?)
            IconButton(
              onPressed: forgotten,
              icon: const Icon(Icons.close),
              color: ink,
              tooltip: "Dismiss",
            ),
        ],
      ),
    );
  }
}

enum NoticeTone { plain, wrong }
