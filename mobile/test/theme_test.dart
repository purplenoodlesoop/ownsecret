import "dart:math";

import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/theme.dart";

void main() {
  const purple = (from: 270.0, to: 300.0);

  const nearBlack = 0.06;

  const apart = 0.3;

  double lightnessOf(Color colour) => HSLColor.fromColor(colour).lightness;

  double contrast(Color one, Color other) {
    final here = one.computeLuminance();
    final there = other.computeLuminance();
    return (max(here, there) + 0.05) / (min(here, there) + 0.05);
  }

  test("the seed is a neon purple", () {
    final asked = HSLColor.fromColor(Appearance.seed);
    expect(asked.hue, inInclusiveRange(purple.from, purple.to));
    expect(asked.saturation, greaterThan(0.9));
  });

  test("both themes draw with the purple itself", () {
    for (final theme in [Appearance.light.theme, Appearance.dark.theme]) {
      expect(theme.colorScheme.primary, Appearance.seed);
      expect(theme.floatingActionButtonTheme.backgroundColor, Appearance.seed);
    }
  });

  test("what the purple sits on is a long way from it", () {
    expect(
      lightnessOf(Appearance.dark.theme.colorScheme.surface),
      lessThan(nearBlack),
    );
    expect(Appearance.light.theme.colorScheme.surface, const Color(0xFFFFFFFF));
    for (final theme in [Appearance.light.theme, Appearance.dark.theme]) {
      expect(
        (lightnessOf(theme.colorScheme.surface) - lightnessOf(Appearance.seed))
            .abs(),
        greaterThan(apart),
      );
    }
  });

  test("what is drawn on the purple reads against it", () {
    for (final theme in [Appearance.light.theme, Appearance.dark.theme]) {
      final colours = theme.colorScheme;
      expect(contrast(colours.onPrimary, colours.primary), greaterThan(4.5));
      expect(contrast(colours.onSurface, colours.surface), greaterThan(4.5));
    }
  });
}
