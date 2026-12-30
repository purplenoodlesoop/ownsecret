import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/model/wordlist.dart";

part "giving.freezed.dart";

enum Clipping { none, held, cleared, kept }

@Freezed(toStringOverride: false)
abstract class Giving with _$Giving {
  const factory Giving({
    required IList<int> places,
    @Default(IListConst([])) IList<String> words,
    @Default("") String typed,
    int? changed,
    String? said,
    @Default(Clipping.none) Clipping clipping,
  }) = _Giving;

  const Giving._();

  factory Giving.from(IList<int> places, IList<String> given) {
    final words = given.where((word) => word.isNotEmpty).toIList();
    final none = Giving(places: places);
    return words.isEmpty ? none : none._filledWith(words);
  }

  static final everyPlace = Iterable<int>.generate(RecoveryPhrase.wordCount)
      .toIList();

  static final _apart = RegExp(r"[^\p{L}\p{M}]+", unicode: true);

  static const _pastedFrom = 3;

  static const proposed = 6;

  static const lettersToPropose = 2;

  int get at => changed ?? words.length;

  bool get isWhole => changed == null && words.length == places.length;

  IList<String> get fits => typed.length < lettersToPropose
      ? const IListConst([])
      : Wordlist.english.fitting(typed);

  bool get isStrange =>
      typed.isNotEmpty && Wordlist.english.fitting(typed).isEmpty;

  String? get meant => Wordlist.english.meantBy(typed);

  IList<String> get answers {
    final drafted = meant ?? typed;
    return switch (changed) {
      final int place => words.put(place, drafted),
      null when typed.isEmpty => words,
      null => words.add(drafted),
    };
  }

  Giving heard(String text) {
    final found = _wordsIn(text);
    return switch (found.length) {
      0 => _typing(""),
      1 when !_endsApart(text) => _typing(found.single),
      1 => _typing(found.single).taken,
      _ => _filled(found),
    };
  }

  Giving pasted(String? text) {
    final found = _wordsIn(text ?? "");
    return found.length < 2 ? _halted(_noPhrase) : _filled(found);
  }

  Giving get taken => switch (meant) {
    final String word => given(word),
    null when typed.isEmpty || isStrange => this,
    null => _halted("More than one word begins like that."),
  };

  Giving given(String word) => copyWith(
    words: at < words.length ? words.put(at, word) : words.add(word),
    typed: "",
    changed: null,
    said: null,
  )._onward;

  Giving changing(int place) {
    if (place == at) {
      return this;
    }
    final settled = switch (meant) {
      final String word => given(word),
      null => this,
    };
    return settled.copyWith(
      changed: place,
      typed: settled.words[place],
      said: null,
    );
  }

  Giving get back => switch (changed) {
    _ when at == 0 => this,
    null => copyWith(words: words.removeLast(), typed: words.last, said: null),
    final int place => copyWith(
      changed: place - 1,
      typed: words[place - 1],
      said: null,
    ),
  };

  Giving get left => changed == null
      ? this
      : copyWith(changed: null, typed: "", said: null)._onward;

  Giving clipped(Clipping how) => copyWith(clipping: how);

  static const _noPhrase = "There is no recovery phrase in that.";

  static bool _endsApart(String text) =>
      text.isNotEmpty && _apart.matchAsPrefix(text, text.length - 1) != null;

  static IList<String> _wordsIn(String text) => text
      .toLowerCase()
      .split(_apart)
      .where((word) => word.isNotEmpty)
      .toIList();

  Giving _typing(String letters) => copyWith(typed: letters, said: null);

  Giving _halted(String why) => copyWith(said: why);

  static bool _isPhrase(IList<String> found) =>
      found.where(Wordlist.english.holds).length * 2 >= found.length ||
      found.every((word) => Wordlist.english.meantBy(word) != null);

  Giving _filled(IList<String> found) {
    final wanted =
        found.length == RecoveryPhrase.wordCount && found.length > places.length
        ? places.map((place) => found[place]).toIList()
        : found;
    if (!_isPhrase(wanted)) {
      return _typing("")._halted(_noPhrase);
    }
    final room = wanted.length == places.length
        ? places.length
        : places.length - at;
    if (wanted.length > room) {
      return _typing("")._halted(
        "Those were ${wanted.length} words, and there is room for $room.",
      );
    }
    return _filledWith(wanted).copyWith(
      clipping: wanted.length < _pastedFrom ? clipping : Clipping.held,
    );
  }

  Giving _filledWith(IList<String> found) {
    final from = found.length == places.length ? 0 : at;
    return copyWith(
      words: [
        ...words.take(from),
        for (final word in found) Wordlist.english.meantBy(word) ?? word,
        ...words.skip(from + found.length),
      ].lock,
      typed: "",
      changed: null,
      said: null,
    )._onward;
  }

  Giving get _onward =>
      switch (words.indexWhere((word) => !Wordlist.english.holds(word))) {
        -1 => this,
        final int strange => copyWith(changed: strange, typed: words[strange]),
      };
}
