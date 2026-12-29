import "package:caffeine/caffeine.dart";
import "package:flutter/widgets.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/update/store/calm.dart";

class KeepsFromUpdates extends StatefulWidget {
  const KeepsFromUpdates({required this.child, super.key});

  final Widget child;

  @override
  State<KeepsFromUpdates> createState() => _KeepsFromUpdatesState();
}

class _KeepsFromUpdatesState extends State<KeepsFromUpdates> {
  late final Scope _scope = Caffeine.of(context);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    changingBegun(_scope, this);
  }

  @override
  void dispose() {
    changingEnded(_scope, this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
