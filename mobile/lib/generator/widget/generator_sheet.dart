import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/generator/model/recipe.dart";
import "package:ownsecret/generator/store/generator.dart";

class GeneratorSheet extends StatelessWidget {
  const GeneratorSheet({super.key});

  static Future<String?> ask(BuildContext context) =>
      showModalBottomSheet<String>(
        context: context,
        isScrollControlled: true,
        builder: (_) => const GeneratorSheet(),
      );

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
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Generate a value",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          _Candidate(value: context.state(candidate)),
          const _Length(),
          const _Switches(),
          const SizedBox(height: 8),
          const _Choices(),
        ],
      ),
    ),
  );
}

class _Length extends StatelessWidget {
  const _Length();

  @override
  Widget build(BuildContext context) {
    final asked = context.state(recipe);
    final scope = Caffeine.of(context);
    return Row(
      children: [
        Text("Length ${asked.length}"),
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

class _Choices extends StatelessWidget {
  const _Choices();

  @override
  Widget build(BuildContext context) {
    final offered = context.state(candidate);
    final scope = Caffeine.of(context);
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => rolled(scope),
            icon: const Icon(Icons.casino_outlined),
            label: const Text("Re-roll"),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(offered),
            child: const Text("Use this"),
          ),
        ),
      ],
    );
  }
}

class _Candidate extends StatelessWidget {
  const _Candidate({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(8),
    ),
    child: SelectableText(
      value,
      style: const TextStyle(fontFamily: "monospace", fontSize: 18),
    ),
  );
}
