import "dart:math";

import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/theme.dart";

void main() {
  const purple = (from: 270.0, to: 300.0);

  const nearBlack = 0.06;

  const nearWhite = 0.94;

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
    }
  });

  test("what the purple sits on is a long way from it", () {
    expect(
      lightnessOf(Appearance.dark.theme.colorScheme.surface),
      lessThan(nearBlack),
    );
    expect(
      lightnessOf(Appearance.light.theme.colorScheme.surface),
      greaterThan(nearWhite),
    );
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

  test("whatever is written reads against what it is written on", () {
    for (final look in Appearance.values) {
      for (final (ink, ground) in [
        (look.ink, look.ground),
        (look.ink, look.card),
        (look.ink, look.hush),
        (look.soft, look.ground),
        (look.soft, look.card),
        (look.said, look.card),
        (look.onWrong, look.wrong),
        (look.onWrong, look.ground),
      ]) {
        expect(contrast(ink, ground), greaterThan(4.5), reason: "$look $ink");
      }
    }
  });

  test("an entry has one colour, and its name reads on it", () {
    for (final look in Appearance.values) {
      final shades = [
        for (final at in Iterable<int>.generate(720)) look.flavour("entry $at"),
      ];
      expect(look.flavour("entry 7"), shades[7]);
      for (final one in shades) {
        expect(contrast(one.ink, one.ground), greaterThan(4.5));
        expect(contrast(one.soft, one.ground), greaterThan(4.5));
        expect(contrast(one.ink, one.tile), greaterThan(4.5));
      }
    }
  });
}
