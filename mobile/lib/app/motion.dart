import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";

enum Motion {
  touch(Duration(milliseconds: 250)),
  sheet(Duration(milliseconds: 220)),
  said(Duration(milliseconds: 1300));

  const Motion(this.length);

  static const curve = Cubic(0.2, 0.9, 0.25, 1);

  final Duration length;

  static bool isWanted(BuildContext context) =>
      !MediaQuery.disableAnimationsOf(context) &&
      !View.of(context).platformDispatcher.accessibilityFeatures.reduceMotion;

  Duration lengthIn(BuildContext context) =>
      isWanted(context) ? length : Duration.zero;
}

class QuietTransitions extends PageTransitionsBuilder {
  const QuietTransitions();

  static const _apple = CupertinoPageTransitionsBuilder();

  static const _android = PredictiveBackPageTransitionsBuilder();

  static const _elsewhere = FadeForwardsPageTransitionsBuilder();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 300);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => Motion.isWanted(context)
      ? switch (Theme.of(context).platform) {
          TargetPlatform.iOS || TargetPlatform.macOS => _apple,
          TargetPlatform.android => _android,
          TargetPlatform.linux ||
          TargetPlatform.windows ||
          TargetPlatform.fuchsia => _elsewhere,
        }.buildTransitions(route, context, animation, secondaryAnimation, child)
      : child;
}
