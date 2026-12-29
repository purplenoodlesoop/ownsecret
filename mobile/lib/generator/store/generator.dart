import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:ownsecret/generator/model/recipe.dart";

final lengthAsked = Event<int>();

final symbolsAsked = Event<bool>();

final numbersAsked = Event<bool>();

final uppercaseAsked = Event<bool>();

final rolled = Event<void>();

final randomness = Store<Random>.accum((_) => Random.secure());

final recipe = Store<Recipe>.accum((ctx) {
  ctx.on(lengthAsked).set((asked) => ctx.current.lengthed(asked));
  ctx.on(symbolsAsked).set((asked) => ctx.current.copyWith(symbols: asked));
  ctx.on(numbersAsked).set((asked) => ctx.current.copyWith(numbers: asked));
  ctx.on(uppercaseAsked).set((asked) => ctx.current.copyWith(uppercase: asked));
  return const Recipe();
});

final candidate = Store<String>.accum((ctx) {
  ctx.on(rolled).set((_) => ctx.read(recipe).generate(ctx.read(randomness)));
  ctx.on(recipe).set((asked) => asked.generate(ctx.read(randomness)));
  return ctx.read(recipe).generate(ctx.read(randomness));
});
