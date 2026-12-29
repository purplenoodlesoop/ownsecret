import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/codes/model/keepass_codes.dart";
import "package:ownsecret/transfer/model/imported.dart";
import "package:ownsecret/transfer/model/keepass_naming.dart";

part "keepass_entry.freezed.dart";

@freezed
abstract class KeepassEntry with _$KeepassEntry {
  const factory KeepassEntry({
    required IList<int> uuid,
    required String title,
    required String username,
    required String password,
    required String url,
    required String notes,
    @Default(IListConst<EntryText>([])) IList<EntryText> strings,
  }) = _KeepassEntry;

  const KeepassEntry._();

  static const titleKey = "Title";

  static const usernameKey = "UserName";

  static const passwordKey = "Password";

  static const urlKey = "URL";

  static const notesKey = "Notes";

  static const ownKeys = ISetConst({
    titleKey,
    usernameKey,
    passwordKey,
    urlKey,
    notesKey,
  });

  Imported get imported {
    final others = strings.withCodes(title);
    return (
      id: uuid.map((byte) => byte.toRadixString(16).padLeft(2, "0")).join(),
      content: EntryContent(
        name: title,
        fields:
            IList<EntryText>([
                  EntryText(key: usernameKey, value: username),
                  if (username.isEmpty) ...others.where((one) => one.names),
                  EntryText(key: passwordKey, value: password),
                  EntryText(key: urlKey, value: url),
                  EntryText(key: notesKey, value: notes),
                  ...others.where((one) => username.isNotEmpty || !one.names),
                ])
                .where((field) => field.value.isNotEmpty)
                .map((field) => field.copyWith(shown: field.isOpen))
                .toIList(),
      ),
    );
  }
}
