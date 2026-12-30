import "dart:async";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:ownsecret/app/motion.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/phrase/model/giving.dart";
import "package:ownsecret/phrase/model/wordlist.dart";
import "package:ownsecret/phrase/widget/word_card.dart";
import "package:ownsecret/phrase/widget/word_chip.dart";
import "package:ownsecret/phrase/widget/word_editor.dart";
import "package:ownsecret/phrase/widget/words_around.dart";

typedef _Held = ({Giving giving, WordEditor editor});

class WordsField extends StatefulWidget {
  WordsField({
    required this.initial,
    required this.onGiven,
    IList<int>? places,
    this.isFirst = true,
    this.outcome,
    super.key,
  }) : places = places ?? Giving.everyPlace;

  final IList<String> initial;

  final IList<int> places;

  final void Function(IList<String> words) onGiven;

  final bool isFirst;

  final Widget? outcome;

  @override
  State<WordsField> createState() => _WordsFieldState();
}

class _WordsFieldState extends State<WordsField> with WidgetsBindingObserver {
  final _typing = FocusNode();

  final _last = FocusNode();

  final _card = GlobalKey();

  late final _held = ValueNotifier<_Held>((
    giving: Giving.from(widget.places, widget.initial),
    editor: _editing(Giving.from(widget.places, widget.initial)),
  ));

  bool get _isPhone => switch (defaultTargetPlatform) {
    TargetPlatform.android || TargetPlatform.iOS => true,
    _ => false,
  };

  bool get _isReadAloud => WidgetsBinding
      .instance
      .platformDispatcher
      .accessibilityFeatures
      .accessibleNavigation;

  WordEditor _editing(Giving giving) =>
      WordEditor(letters: giving.typed, isMarked: _isPhone && !_isReadAloud);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _typing.addListener(_seen);
    if (widget.outcome != null) {
      _shown();
    }
  }

  @override
  void didChangeMetrics() => _seen();

  void _seen() {
    if (_typing.hasFocus) {
      _shown();
    }
  }

  @override
  void didUpdateWidget(WordsField old) {
    super.didUpdateWidget(old);
    if (widget.outcome != null && old.outcome == null) {
      _shown();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _held.value.editor.dispose();
    _held.dispose();
    _typing.dispose();
    _last.dispose();
    super.dispose();
  }

  void _went(Giving next) {
    final (:giving, :editor) = _held.value;
    final stays = next.at == giving.at && next.words == giving.words;
    if (stays && editor.shows(next.typed)) {
      _held.value = (giving: next, editor: editor);
    } else {
      _held.value = (giving: next, editor: _editing(next));
      WidgetsBinding.instance.addPostFrameCallback((_) => editor.dispose());
    }
    widget.onGiven(next.answers);
    if (!stays) {
      _movedOn(next);
    }
    _shown();
  }

  bool get _isWebReadAloud =>
      kIsWeb && WidgetsBinding.instance.semanticsEnabled;

  void _touched(Giving next) {
    if (_isWebReadAloud) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
    _went(next);
    _movedOn(next);
  }

  void _movedOn(Giving next) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_isWebReadAloud) {
        Timer.run(() => _focused(next));
      } else {
        _focused(next);
      }
    });
  }

  void _focused(Giving next) {
    if (!mounted) {
      return;
    }
    if (!next.isWhole) {
      _typing.requestFocus();
    } else if (FocusManager.instance.highlightMode ==
        FocusHighlightMode.traditional) {
      _last.requestFocus();
    } else {
      _typing.unfocus();
    }
  }

  void _shown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      WidgetsBinding.instance
        ..addPostFrameCallback((_) => _broughtUp())
        ..scheduleFrame();
    });
  }

  void _broughtUp() {
    if (_card.currentContext?.findRenderObject() case final RenderBox card
        when mounted && card.hasSize) {
      card.showOnScreen(
        rect: Rect.fromLTRB(
          0,
          0,
          card.size.width,
          card.size.height + CardPage.underDock(context),
        ),
        duration: Motion.touch.lengthIn(context),
        curve: Motion.curve,
      );
    }
  }

  void _heard(String text) {
    final giving = _held.value.giving;
    final takesBack = text.isEmpty && giving.typed.isEmpty;
    _went(takesBack ? giving.back : giving.heard(WordEditor.lettersOf(text)));
  }

  Future<void> _paste() async {
    final held = await _clipboard;
    if (mounted) {
      _touched(_held.value.giving.pasted(held));
    }
  }

  Future<String?> get _clipboard async {
    try {
      return (await Clipboard.getData(Clipboard.kTextPlain))?.text;
    } on PlatformException catch (_) {
      return null;
    }
  }

  Future<void> _clear() async {
    final how = await _cleared;
    if (mounted) {
      _went(_held.value.giving.clipped(how));
    }
  }

  Future<Clipping> get _cleared async {
    try {
      await Clipboard.setData(const ClipboardData(text: ""));
      return Clipping.cleared;
    } on PlatformException catch (_) {
      return Clipping.kept;
    }
  }

  KeyEventResult _pressed(FocusNode node, KeyEvent event) {
    final giving = _held.value.giving;
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    final isHere = _typing.hasFocus || giving.isWhole;
    if (event.logicalKey == LogicalKeyboardKey.backspace &&
        isHere &&
        giving.typed.isEmpty &&
        giving.at > 0) {
      _went(giving.back);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape &&
        giving.changed != null) {
      _went(giving.left);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) => Spaced(
    child: Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _pressed,
      child: TextFieldTapRegion(
        child: ValueListenableBuilder(
          valueListenable: _held,
          builder: (context, held, _) {
            final (:giving, :editor) = held;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Gathered(giving: giving, last: _last, onChanged: _touched),
                if (giving.isWhole)
                  KeyedSubtree(
                    key: _card,
                    child:
                        widget.outcome ??
                        WordsWhole(count: giving.places.length),
                  )
                else
                  WordCard(
                    key: _card,
                    giving: giving,
                    onGiven: (word) => _touched(giving.given(word)),
                    onPaste: () => unawaited(_paste()),
                    field: _Letters(
                      name: WordCard.nameOf(giving.places[giving.at]),
                      editor: editor,
                      focus: _typing,
                      isFirst: widget.isFirst && !_isReadAloud,
                      ink: Appearance.of(context)
                          .flavourAt(FlavourHue.hueAt(giving.places[giving.at]))
                          .ink,
                      onTyped: _heard,
                      onTaken: () => _went(_held.value.giving.taken),
                    ),
                  ),
                if (widget.outcome case final Widget said when !giving.isWhole)
                  Padding(padding: const EdgeInsets.only(top: 8), child: said),
                ClippedWords(
                  clipping: giving.clipping,
                  onCleared: () => unawaited(_clear()),
                ),
              ],
            );
          },
        ),
      ),
    ),
  );
}

class _Gathered extends StatelessWidget {
  const _Gathered({
    required this.giving,
    required this.last,
    required this.onChanged,
  });

  final Giving giving;

  final FocusNode last;

  final void Function(Giving) onChanged;

  @override
  Widget build(BuildContext context) => giving.words.isEmpty
      ? const SizedBox.shrink()
      : Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final (index, word) in giving.words.indexed)
                _GatheredWord(
                  key: ValueKey(index),
                  giving: giving,
                  index: index,
                  word: word,
                  focus: index == giving.places.length - 1 ? last : null,
                  onChanged: onChanged,
                ),
            ],
          ),
        );
}

class _GatheredWord extends StatelessWidget {
  const _GatheredWord({
    required this.giving,
    required this.index,
    required this.word,
    required this.focus,
    required this.onChanged,
    super.key,
  });

  final Giving giving;

  final int index;

  final String word;

  final FocusNode? focus;

  final void Function(Giving) onChanged;

  @override
  Widget build(BuildContext context) {
    final place = giving.places[index];
    final isStrange = !Wordlist.english.holds(word);
    final isOpen = index == giving.changed;
    return Semantics(
      container: true,
      button: true,
      label: switch ((isOpen, isStrange)) {
        (true, _) => "Word ${place + 1}, being changed",
        (_, true) => "Word ${place + 1}, not one of the words",
        _ => "Word ${place + 1}, given",
      },
      onTap: () => onChanged(giving.changing(index)),
      onTapHint: "change it",
      excludeSemantics: true,
      child: WordChip(
        place: place,
        word: word,
        isStrange: isStrange,
        isOpen: isOpen,
        focusNode: focus,
        onTap: () => onChanged(giving.changing(index)),
      ),
    );
  }
}

class _Letters extends StatelessWidget {
  const _Letters({
    required this.name,
    required this.editor,
    required this.focus,
    required this.isFirst,
    required this.onTyped,
    required this.onTaken,
    required this.ink,
  });

  final String name;

  final Color ink;

  final WordEditor editor;

  final FocusNode focus;

  final bool isFirst;

  final void Function(String) onTyped;

  final VoidCallback onTaken;

  static const _largest = 1.6;

  static final _keptIn = <Type, Action<Intent>>{
    CopySelectionTextIntent: DoNothingAction(),
    UndoTextIntent: DoNothingAction(),
    RedoTextIntent: DoNothingAction(),
  };

  @override
  Widget build(BuildContext context) => Actions(
    actions: _keptIn,
    child: MediaQuery.withClampedTextScaling(
      maxScaleFactor: _largest,
      child: Named(
        name,
        child: TextField(
          controller: editor,
          focusNode: focus,
          autofocus: isFirst,
          autocorrect: false,
          enableSuggestions: false,
          enableIMEPersonalizedLearning: false,
          smartDashesType: SmartDashesType.disabled,
          smartQuotesType: SmartQuotesType.disabled,
          spellCheckConfiguration: const SpellCheckConfiguration.disabled(),
          autofillHints: null,
          textInputAction: TextInputAction.next,
          contextMenuBuilder: (_, state) => WordMenu(state),
          scrollPadding: EdgeInsets.zero,
          style: Theme.of(context).textTheme.headlineLarge
              ?.copyWith(color: ink),
          cursorColor: ink,
          cursorWidth: 3,
          cursorRadius: const Radius.circular(2),
          decoration: const InputDecoration(
            isCollapsed: true,
            contentPadding: EdgeInsets.only(top: 6),
            border: InputBorder.none,
          ),
          onChanged: onTyped,
          onEditingComplete: () {},
          onSubmitted: (_) => onTaken(),
        ),
      ),
    ),
  );
}
