extension Masked on String {
  static const character = "•";

  String get masked => replaceAll(RegExp(r"[^\n]"), character);
}
