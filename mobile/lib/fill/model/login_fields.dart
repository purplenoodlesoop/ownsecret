import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/fill/model/login.dart";
import "package:ownsecret/fill/model/site.dart";
import "package:ownsecret/transfer/model/keepass_naming.dart";

extension LoginFields on EntryContent {
  static const websiteKey = "website";

  static const exactKey = "exact $websiteKey";

  static const usernameKey = "username";

  static const passwordKey = "password";

  static const _exact = "exact";

  static const _secrets = ISetConst({
    "password",
    "pass",
    "passwd",
    "pwd",
    "пароль",
  });

  Iterable<EntryText> get _texts =>
      fields.whereType<EntryText>().where((field) => field.value.isNotEmpty);

  IList<Site> get sites => _texts
      .map(
        (field) => switch (field.plainKey) {
          final key when key.startsWith(_exact) =>
            field.copyWith(key: key.substring(_exact.length)).places
                ? Site.of(field.value, exact: true)
                : null,
          _ => field.places ? Site.of(field.value) : null,
        },
      )
      .nonNulls
      .toIList();

  String get username =>
      _texts.where((field) => field.names).firstOrNull?.value ?? "";

  String? get password => _texts.where(_isSecret).firstOrNull?.value;

  Login? login(String entryId) => switch (password) {
    null => null,
    final String held => Login(
      id: entryId,
      name: name,
      username: username,
      password: held,
      sites: sites,
    ),
  };

  Site? get suggested => Site.of(name);

  EntryContent placedAt(String address) => copyWith(
    fields: fields.add(
      EntryField(key: websiteKey, value: address, shown: true),
    ),
  );

  EntryContent withPassword(String changed) {
    final at = fields.indexWhere(
      (field) => field is EntryText && _isSecret(field),
    );
    return copyWith(
      fields: at < 0
          ? fields.add(EntryField(key: passwordKey, value: changed))
          : fields.replace(at, switch (fields[at]) {
              final EntryText text => text.copyWith(value: changed),
              final EntryImage image => image,
            }),
    );
  }

  static bool _isSecret(EntryText field) => _secrets.contains(field.plainKey);
}
