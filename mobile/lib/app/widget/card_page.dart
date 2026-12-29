import "dart:math";

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/dock.dart";

class CardPage extends StatelessWidget {
  CardPage({
    required String title,
    required List<Widget> children,
    this.dock = const [],
    super.key,
  }) : slivers = [
         SliverToBoxAdapter(child: PageTitle(title)),
         SliverList.list(children: children),
       ];

  const CardPage.slivers({
    required this.slivers,
    this.dock = const [],
    super.key,
  });

  final List<Widget> slivers;

  final List<Widget> dock;

  static double underDock(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(Space.underDock.size);

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: Appearance.of(context).system,
    child: Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, room) => CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        _aside(room.maxWidth),
                        Space.top.size,
                        _aside(room.maxWidth),
                        dock.isEmpty ? Space.top.size : underDock(context),
                      ),
                      sliver: SliverMainAxisGroup(slivers: slivers),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (dock.isNotEmpty)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Dock(children: dock),
            ),
        ],
      ),
    ),
  );

  static double _aside(double width) =>
      max(0, (width - Space.column.size) / 2) + Space.edge.size;
}

class PageTitle extends StatelessWidget {
  const PageTitle(this.said, {super.key});

  final String said;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(8, 0, 8, 20),
    child: Semantics(
      header: true,
      namesRoute: true,
      child: Text(said, style: Theme.of(context).textTheme.headlineLarge),
    ),
  );
}
