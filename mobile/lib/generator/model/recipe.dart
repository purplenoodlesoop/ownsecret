import "dart:math";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "recipe.freezed.dart";

@freezed
abstract class Recipe with _$Recipe {
  const factory Recipe({
    @Default(Recipe.openingLength) int length,
    @Default(true) bool symbols,
    @Default(true) bool numbers,
    @Default(true) bool uppercase,
  }) = _Recipe;

  const Recipe._();

  static const shortest = 4;

  static const longest = 32;

  static const openingLength = 12;

  static const lowercaseLetters = "abcdefghijklmnopqrstuvwxyz";

  static const uppercaseLetters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";

  static const digits = "0123456789";

  static const symbolMarks = r"!#$%&*+-=?@^_~";

  Recipe lengthed(int asked) =>
      copyWith(length: asked.clamp(shortest, longest));

  IList<String> get alphabets => IList([
    lowercaseLetters,
    if (uppercase) uppercaseLetters,
    if (numbers) digits,
    if (symbols) symbolMarks,
  ]);

  String generate(Random random) {
    final everything = alphabets.join();
    return IList([
      ...alphabets.map((alphabet) => _drawFrom(alphabet, random)),
      ...Iterable<String>.generate(
        max(0, length - alphabets.length),
        (_) => _drawFrom(everything, random),
      ),
    ]).shuffle(random).join();
  }

  static String _drawFrom(String alphabet, Random random) =>
      alphabet[random.nextInt(alphabet.length)];
}
