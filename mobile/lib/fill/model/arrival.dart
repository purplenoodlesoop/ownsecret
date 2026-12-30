import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/fill/model/login_fields.dart";
import "package:ownsecret/fill/model/public_suffixes.dart";

part "arrival.freezed.dart";
part "arrival.g.dart";

@Freezed(toStringOverride: false)
abstract class Arrival with _$Arrival {
  const factory Arrival({
    required String id,
    required String place,
    required String username,
    required String password,
    String? host,
    App? app,
    @Default(IListConst<String>([])) IList<String> picked,
  }) = _Arrival;

  const Arrival._();

  factory Arrival.fromJson(Map<String, Object?> json) =>
      _$ArrivalFromJson(json);

  VaultEntry? changes(IList<VaultEntry> owned, PublicSuffixes suffixes) => owned
      .where(
        (entry) =>
            entry.content.password != null &&
            entry.content.username.trim() == username.trim() &&
            _belongs(entry, suffixes),
      )
      .firstOrNull;

  EntryContent get made => EntryContent(
    name: place,
    fields: IList([
      if (username.isNotEmpty)
        EntryField(key: LoginFields.usernameKey, value: username, shown: true),
      EntryField(key: LoginFields.passwordKey, value: password),
      if (host case final String at)
        EntryField(
          key: LoginFields.websiteKey,
          value: "https://$at",
          shown: true,
        ),
    ]),
  );

  Pick? pickOf(String entryId) => switch (app) {
    final App at => Pick(app: at.id, name: at.name, entryId: entryId),
    null => null,
  };

  bool isHeldBy(VaultEntry? entry) => entry?.content.password == password;

  bool _belongs(VaultEntry entry, PublicSuffixes suffixes) =>
      picked.contains(entry.entryId) ||
      switch (host) {
        final String at => entry.content.sites.any(
          (site) => site.covers(at, suffixes),
        ),
        null => false,
      };
}

@freezed
abstract class App with _$App {
  const factory App({required String id, required String name}) = _App;

  factory App.fromJson(Map<String, Object?> json) => _$AppFromJson(json);
}

@freezed
abstract class Pick with _$Pick {
  const factory Pick({
    required String app,
    required String name,
    required String entryId,
  }) = _Pick;

  const Pick._();

  factory Pick.fromJson(Map<String, Object?> json) => _$PickFromJson(json);

  static const _page = "https://";

  String? get site => app.startsWith(_page) ? app : null;
}
