import "package:flutter/material.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/touch_card.dart";
import "package:ownsecret/phrase/model/giving.dart";

class WordsWhole extends StatelessWidget {
  const WordsWhole({required this.count, super.key});

  final int count;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: TouchCard(
      padding: EdgeInsets.all(Space.inside.size),
      child: NamedRow(
        leading: const Tile(
          colour: Appearance.seed,
          child: Icon(Icons.check_rounded, color: Appearance.onSeed),
        ),
        name: Text(count == 4 ? "All four are here" : "All twelve are here"),
        under: const Text("Touch a word to change it"),
      ),
    ),
  );
}

class ClippedWords extends StatelessWidget {
  const ClippedWords({
    required this.clipping,
    required this.onCleared,
    super.key,
  });

  final Clipping clipping;

  final VoidCallback onCleared;

  @override
  Widget build(BuildContext context) => switch (clipping) {
    Clipping.none => const SizedBox.shrink(),
    Clipping.held => Padding(
      padding: const EdgeInsets.only(left: 8, top: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "The words are still in the clipboard.",
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          TextButton(onPressed: onCleared, child: const Text("Clear it")),
        ],
      ),
    ),
    Clipping.cleared => const Remark("The clipboard is empty now."),
    Clipping.kept => const Remark(
      "The clipboard could not be cleared from here.",
    ),
  };
}

class WordMenu extends StatelessWidget {
  const WordMenu(this.state, {super.key});

  final EditableTextState state;

  static const _offered = {
    ContextMenuButtonType.paste,
    ContextMenuButtonType.selectAll,
  };

  @override
  Widget build(BuildContext context) =>
      AdaptiveTextSelectionToolbar.buttonItems(
        anchors: state.contextMenuAnchors,
        buttonItems: [
          for (final item in state.contextMenuButtonItems)
            if (_offered.contains(item.type)) item,
        ],
      );
}
