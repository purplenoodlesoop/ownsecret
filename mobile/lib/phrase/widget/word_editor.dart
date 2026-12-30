import "package:flutter/widgets.dart";

class WordEditor extends TextEditingController {
  WordEditor({required String letters, required this.isMarked})
    : super.fromValue(_valueOf(letters, isMarked: isMarked));

  final bool isMarked;

  static const _mark = "\u200B";

  static String lettersOf(String text) => text.replaceAll(_mark, "");

  static TextEditingValue _valueOf(String letters, {required bool isMarked}) {
    final text = isMarked ? "$_mark$letters" : letters;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  @override
  set value(TextEditingValue wanted) {
    final chosen = wanted.selection;
    super.value =
        wanted.text.startsWith(_mark) && chosen.isValid && chosen.start == 0
        ? wanted.copyWith(
            selection: chosen.copyWith(
              baseOffset: chosen.baseOffset.clamp(1, wanted.text.length),
              extentOffset: chosen.extentOffset.clamp(1, wanted.text.length),
            ),
          )
        : wanted;
  }

  bool shows(String letters) =>
      text == _valueOf(letters, isMarked: isMarked).text;
}
