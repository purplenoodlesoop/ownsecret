import "package:flutter/material.dart";
import "package:ownsecret/app/motion.dart";
import "package:ownsecret/app/theme.dart";

class Sheet extends StatelessWidget {
  const Sheet({
    required this.title,
    required this.children,
    this.actions = const [],
    super.key,
  });

  final String title;

  final List<Widget> children;

  final List<Widget> actions;

  static Future<T?> show<T>(BuildContext context, Widget sheet) =>
      showModalBottomSheet<T>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        sheetAnimationStyle: Motion.isWanted(context)
            ? AnimationStyle(
                duration: Motion.sheet.length,
                reverseDuration: Motion.sheet.length,
              )
            : AnimationStyle.noAnimation,
        builder: (_) => sheet,
      );

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          Space.edge.size,
          Space.top.size,
          Space.edge.size,
          Space.edge.size,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
              child: Semantics(
                header: true,
                namesRoute: true,
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),
            ...children,
            if (actions.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(top: Space.edge.size),
                child: Row(spacing: Space.dock.size, children: actions),
              ),
          ],
        ),
      ),
    ),
  );
}

class SheetText extends StatelessWidget {
  const SheetText(this.said, {super.key});

  final String said;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
    child: Text(
      said,
      style: Theme.of(context).textTheme.bodyMedium
          ?.copyWith(color: Appearance.of(context).soft),
    ),
  );
}
