import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/entry_content.dart";

extension KeepassNaming on EntryText {
  static const _names = ISetConst({
    "login",
    "username",
    "user",
    "email",
    "mail",
    "логин",
    "имяпользователя",
    "пользователь",
    "почта",
    "емейл",
    "имейл",
  });

  static const _places = ISetConst({
    "url",
    "website",
    "site",
    "web",
    "link",
    "сайт",
    "ссылка",
  });

  static final _number = RegExp(r"\s*\(\d+\)$");

  static final _between = RegExp(r"[\s_.-]+");

  String get plainKey =>
      key.toLowerCase().replaceFirst(_number, "").replaceAll(_between, "");

  bool get names => _names.contains(plainKey);

  bool get places => _places.contains(plainKey);

  bool get isOpen => !value.contains("\n") && (names || places);
}
