import "package:flutter/widgets.dart";

enum ValuePlacement {
  besideItsKey(
    direction: Axis.horizontal,
    alignment: CrossAxisAlignment.center,
    share: 1,
  ),
  underItsKey(
    direction: Axis.vertical,
    alignment: CrossAxisAlignment.stretch,
    share: 0,
  );

  const ValuePlacement({
    required this.direction,
    required this.alignment,
    required this.share,
  });

  final Axis direction;
  final CrossAxisAlignment alignment;
  final int share;

  static ValuePlacement of(String value) =>
      value.contains("\n") ? underItsKey : besideItsKey;
}
