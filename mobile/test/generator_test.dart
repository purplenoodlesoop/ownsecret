import "dart:math";

import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/generator/model/recipe.dart";

void main() {
  bool holdsAny(String value, String alphabet) =>
      value.split("").any(alphabet.contains);

  group("the generator", () {
    test("opens at twelve with symbols, numbers and uppercase on", () {
      const opened = Recipe();
      expect(opened.length, 12);
      expect(opened.symbols, isTrue);
      expect(opened.numbers, isTrue);
      expect(opened.uppercase, isTrue);
    });

    test("stops at four and at thirty-two", () {
      expect(const Recipe().lengthed(1).length, 4);
      expect(const Recipe().lengthed(4).length, 4);
      expect(const Recipe().lengthed(19).length, 19);
      expect(const Recipe().lengthed(32).length, 32);
      expect(const Recipe().lengthed(90).length, 32);
    });

    test("draws every length the slider allows", () {
      final random = Random(7);
      for (final length in Iterable<int>.generate(
        Recipe.longest - Recipe.shortest + 1,
        (step) => Recipe.shortest + step,
      )) {
        expect(
          (const Recipe().lengthed(length)).generate(random).length,
          length,
        );
      }
    });

    test("obeys every switch, and always holds a lowercase letter", () {
      final random = Random(11);
      for (final symbols in [true, false]) {
        for (final numbers in [true, false]) {
          for (final uppercase in [true, false]) {
            final recipe = Recipe(
              symbols: symbols,
              numbers: numbers,
              uppercase: uppercase,
            );
            for (final _ in Iterable<int>.generate(40)) {
              final value = recipe.generate(random);
              expect(holdsAny(value, Recipe.lowercaseLetters), isTrue);
              expect(holdsAny(value, Recipe.symbolMarks), symbols);
              expect(holdsAny(value, Recipe.digits), numbers);
              expect(holdsAny(value, Recipe.uppercaseLetters), uppercase);
            }
          }
        }
      }
    });

    test("draws a different candidate when it is re-rolled", () {
      final random = Random(3);
      const recipe = Recipe();
      expect(recipe.generate(random), isNot(recipe.generate(random)));
    });
  });
}
