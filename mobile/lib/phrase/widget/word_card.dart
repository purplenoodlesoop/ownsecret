import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:ownsecret/app/motion.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/touch_card.dart";
import "package:ownsecret/phrase/model/giving.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/model/wordlist.dart";

class WordCard extends StatelessWidget {
  const WordCard({
    required this.giving,
    required this.field,
    required this.onGiven,
    required this.onPaste,
    super.key,
  });

  final Giving giving;

  final Widget field;

  final void Function(String word) onGiven;

  final VoidCallback onPaste;

  static String nameOf(int place) =>
      "Word ${place + 1} of ${RecoveryPhrase.wordCount}";

  @override
  Widget build(BuildContext context) {
    final place = giving.places[giving.at];
    final flavour = Appearance.of(context).flavourAt(FlavourHue.hueAt(place));
    return AnimatedContainer(
      duration: Motion.touch.lengthIn(context),
      decoration: BoxDecoration(
        color: flavour.ground,
        borderRadius: Rounding.head.all,
      ),
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            liveRegion: true,
            child: Text(
              nameOf(place),
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: flavour.soft),
            ),
          ),
          field,
          const SizedBox(height: 14),
          _Under(
            giving: giving,
            flavour: flavour,
            onGiven: onGiven,
            onPaste: onPaste,
          ),
        ],
      ),
    );
  }
}

class _Under extends StatelessWidget {
  const _Under({
    required this.giving,
    required this.flavour,
    required this.onGiven,
    required this.onPaste,
  });

  final Giving giving;

  final Flavour flavour;

  final void Function(String word) onGiven;

  final VoidCallback onPaste;

  static const _least = 48.0;

  @override
  Widget build(BuildContext context) {
    final near = giving.isStrange
        ? Wordlist.english.nearTo(giving.typed)
        : const IListConst<String>([]);
    final fits = giving.fits;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _least),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          if (giving._saying(near) case final String said)
            _Line(said, flavour: flavour, isLive: true)
          else if (giving.typed.isEmpty && giving.words.isEmpty) ...[
            _Line(
              "The first letters are enough. You can also paste them all.",
              flavour: flavour,
            ),
            _Pill("Paste", flavour: flavour, onTap: onPaste),
          ],
          if (near.isNotEmpty || fits.isNotEmpty)
            Wrap(
              spacing: Space.between.size,
              runSpacing: Space.between.size,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (final word in near.followedBy(fits.take(Giving.proposed)))
                  _Pill(
                    word,
                    flavour: flavour,
                    isMeant: word == giving.meant,
                    onTap: () => onGiven(word),
                  ),
                if (fits.length > Giving.proposed)
                  _Line(
                    "and ${fits.length - Giving.proposed} more",
                    flavour: flavour,
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

extension on Giving {
  String? _saying(IList<String> near) => switch (this) {
    Giving(isStrange: true) when near.isEmpty =>
      "“$typed” is not one of the words. Have another look at it.",
    Giving(isStrange: true) =>
      "“$typed” is not one of the words. Is it one of these?",
    _ => said,
  };
}

class _Line extends StatelessWidget {
  const _Line(this.said, {required this.flavour, this.isLive = false});

  final String said;

  final Flavour flavour;

  final bool isLive;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: isLive,
    child: Text(
      said,
      style: Theme.of(context).textTheme.bodySmall
          ?.copyWith(color: flavour.soft, fontSize: 15.5),
    ),
  );
}

class _Pill extends StatelessWidget {
  const _Pill(
    this.word, {
    required this.flavour,
    required this.onTap,
    this.isMeant = false,
  });

  final String word;

  final Flavour flavour;

  final bool isMeant;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => TouchCard(
    colour: isMeant ? flavour.ink : flavour.tile,
    rounding: Rounding.dock,
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12.5),
    onTap: onTap,
    child: Text(
      word,
      style: Theme.of(context).textTheme.titleMedium
          ?.copyWith(color: isMeant ? flavour.ground : flavour.ink),
    ),
  );
}
