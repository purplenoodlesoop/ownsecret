import "package:fast_immutable_collections/fast_immutable_collections.dart";

final class KnownSites {
  const KnownSites._(this._hosts);

  factory KnownSites.of(String listed) => KnownSites._(
    IMap.fromEntries(
      listed
          .split("\n")
          .where((line) => line.isNotEmpty && !line.startsWith("#"))
          .map((line) => line.split(": "))
          .expand(
            (service) => service.last
                .split(", ")
                .map((name) => MapEntry(_plain(name), service.first)),
          ),
    ),
  );

  static const asset = "known/sites.txt";

  static final _bracketed = RegExp(r"\([^)]*\)|\[[^\]]*\]");

  static final _blank = RegExp(r"\s+");

  static final _unspoken = RegExp(r"[^\p{L}\p{N}]", unicode: true);

  static final _number = RegExp(r"^#?[0-9]+$");

  static const _asides = ISetConst({
    "account",
    "business",
    "login",
    "main",
    "my",
    "new",
    "old",
    "password",
    "personal",
    "private",
    "second",
    "work",
    "аккаунт",
    "личная",
    "личный",
    "логин",
    "мой",
    "новый",
    "пароль",
    "рабочая",
    "рабочий",
    "старый",
    "חדש",
    "חשבון",
    "ישן",
    "סיסמה",
    "עבודה",
    "אישי",
  });

  final IMap<String, String> _hosts;

  ISet<String> get hosts => _hosts.values.toISet();

  String? hostOf(String name) {
    final words = name
        .replaceAll(_bracketed, " ")
        .split(_blank)
        .where((word) => !word.contains("@"));
    return _hosts[_plain(words.join())] ??
        _hosts[_plain(words.where((word) => !_isAside(word)).join())];
  }

  static bool _isAside(String word) =>
      _number.hasMatch(word) || _asides.contains(_plain(word));

  static String _plain(String name) =>
      name.toLowerCase().replaceAll("+", "plus").replaceAll(_unspoken, "");
}
