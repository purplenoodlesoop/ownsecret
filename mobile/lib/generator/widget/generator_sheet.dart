import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/sheet.dart";
import "package:ownsecret/app/widget/touch_card.dart";
import "package:ownsecret/generator/model/recipe.dart";
import "package:ownsecret/generator/store/generator.dart";

class GeneratorSheet extends StatelessWidget {
  const GeneratorSheet({super.key});

  static Future<String?> ask(BuildContext context) =>
      Sheet.show<String>(context, const GeneratorSheet());

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (ctx) =>
        Caffeine.of(ctx).fork(overrides: <StoreOverride>{recipe, candidate}),
    child: const _Offer(),
  );
}

class _Offer extends StatelessWidget {
  const _Offer();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final offered = context.state(candidate);
    return Sheet(
      title: "Generate a value",
      actions: [
        PillButton(onPressed: () => rolled(scope), label: "Re-roll"),
        PillButton(
          onPressed: () => Navigator.of(context).pop(offered),
          label: "Use this",
          weight: Weight.leading,
        ),
      ],
      children: [
        _Candidate(value: offered),
        const Spaced(
          child: TouchCard(
            padding: EdgeInsets.fromLTRB(8, 12, 8, 8),
            child: Column(children: [_Length(), _Switches()]),
          ),
        ),
      ],
    );
  }
}

class _Length extends StatelessWidget {
  const _Length();

  @override
  Widget build(BuildContext context) {
    final asked = context.state(recipe);
    final scope = Caffeine.of(context);
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Text("Length ${asked.length}"),
        ),
        Expanded(
          child: Slider(
            value: asked.length.toDouble(),
            min: Recipe.shortest.toDouble(),
            max: Recipe.longest.toDouble(),
            divisions: Recipe.longest - Recipe.shortest,
            label: "${asked.length}",
            onChanged: (asked) => lengthAsked(scope, asked.round()),
          ),
        ),
      ],
    );
  }
}

class _Switches extends StatelessWidget {
  const _Switches();

  @override
  Widget build(BuildContext context) {
    final asked = context.state(recipe);
    final scope = Caffeine.of(context);
    return Column(
      children: [
        SwitchListTile(
          title: const Text("Symbols"),
          value: asked.symbols,
          onChanged: (wanted) => symbolsAsked(scope, wanted),
        ),
        SwitchListTile(
          title: const Text("Numbers"),
          value: asked.numbers,
          onChanged: (wanted) => numbersAsked(scope, wanted),
        ),
        SwitchListTile(
          title: const Text("Uppercase"),
          value: asked.uppercase,
          onChanged: (wanted) => uppercaseAsked(scope, wanted),
        ),
      ],
    );
  }
}

class _Candidate extends StatelessWidget {
  const _Candidate({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) => Spaced(
    child: TouchCard(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: SizedBox(
        width: double.infinity,
        child: SelectableText(
          value,
          style: Lettering.secret(Theme.of(context).textTheme.labelMedium),
        ),
      ),
    ),
  );
}
