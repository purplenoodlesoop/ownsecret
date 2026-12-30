import "dart:io";

import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/fill/model/arrival.dart";
import "package:ownsecret/fill/model/login_fields.dart";
import "package:ownsecret/fill/model/public_suffixes.dart";
import "package:ownsecret/fill/model/site.dart";

import "fake/fixtures.dart";

void main() {
  EntryContent content(Map<String, String> fields) => EntryContent(
    name: "Example",
    fields: fields.entries
        .map<EntryField>((one) => EntryField(key: one.key, value: one.value))
        .toIList(),
  );

  final suffixes = PublicSuffixes.of(
    File(PublicSuffixes.asset).readAsStringSync(),
  );

  test("a login is read out of an imported entry's fields", () {
    final login = content({
      "UserName": "ann",
      "Password": "swordfish",
      "URL": "http://example.org/login",
      "Exact website": "https://accounts.example.com",
      "Notes": "https://not-an-address.example",
    }).login("one")!;
    expect(login.username, "ann");
    expect(login.password, "swordfish");
    expect(login.sites, [
      const Site(host: "example.org"),
      const Site(host: "accounts.example.com", exact: true),
    ]);
  });

  test("an entry with no password makes no login", () {
    expect(content({"URL": "example.org", "password": ""}).login("one"), null);
  });

  test("a login holds nothing of the entry's other fields", () {
    final held = content({
      "password": "swordfish",
      "PIN": "9371",
      "recovery code": "tangerine",
    }).copyWith(name: "Bank");
    final written = held
        .copyWith(
          fields: held.fields.add(
            EntryField.image(key: "card", image: Bytes.of(const [7, 7])),
          ),
        )
        .login("one")!
        .toJson();
    expect(written.keys, ["id", "name", "username", "password", "sites"]);
    expect("$written", isNot(contains("9371")));
    expect("$written", isNot(contains("tangerine")));
  });

  test("neither a login nor an arrival prints its password", () {
    final login = content({"password": "swordfish"}).login("one");
    const arrival = Arrival(
      id: "a",
      place: "example.org",
      username: "ann",
      password: "swordfish",
    );
    expect("$login $arrival", isNot(contains("swordfish")));
  });

  test("a saved password changes the entry of that user on that site", () {
    const arrival = Arrival(
      id: "a",
      place: "www.example.org",
      host: "www.example.org",
      username: "ann",
      password: "new",
    );
    final hers = Fixture.entry(
      entryId: "hers",
      fields: content({
        "username": "ann",
        "password": "old",
        "website": "example.org",
        "note": "kept",
      }).fields,
    );
    final bobs = hers.copyWith(
      entryId: "bobs",
      content: content({
        "username": "bob",
        "password": "old",
        "website": "example.org",
      }),
    );
    final elsewhere = hers.copyWith(
      entryId: "elsewhere",
      content: content({
        "username": "ann",
        "password": "old",
        "website": "example.com",
      }),
    );
    final changed = arrival.changes(IList([bobs, elsewhere, hers]), suffixes)!;
    expect(changed.entryId, "hers");
    final after = changed.content.withPassword(arrival.password);
    expect(after.password, "new");
    expect(after.fields.length, hers.content.fields.length);
    expect(arrival.changes(IList([bobs, elsewhere]), suffixes), null);
  });

  test("a saved password nobody has makes an entry that is offered there", () {
    const arrival = Arrival(
      id: "a",
      place: "www.example.org",
      host: "www.example.org",
      username: "ann",
      password: "new",
    );
    final made = arrival.made.login("one")!;
    expect(made.username, "ann");
    expect(made.password, "new");
    expect(made.sites.single.covers("example.org", suffixes), isTrue);
  });

  test("a password saved in an app is a pick of its entry for that app", () {
    const arrival = Arrival(
      id: "a",
      place: "Example",
      username: "ann",
      password: "new",
      app: App(id: "org.example.app:00ff", name: "Example"),
      picked: IListConst(["hers"]),
    );
    final hers = Fixture.entry(
      entryId: "hers",
      fields: content({"username": "ann", "password": "old"}).fields,
    );
    expect(
      arrival.changes(
        IList([hers.copyWith(entryId: "another"), hers]),
        suffixes,
      ),
      hers,
    );
    expect(
      arrival.pickOf("hers"),
      const Pick(app: "org.example.app:00ff", name: "Example", entryId: "hers"),
    );
  });

  test(
    "a password saved on a site changes the entry that was picked there",
    () {
      const arrival = Arrival(
        id: "a",
        place: "example.org",
        host: "example.org",
        username: "ann",
        password: "new",
        picked: IListConst(["hers"]),
      );
      final hers = Fixture.entry(
        entryId: "hers",
        fields: content({"username": "ann", "password": "old"}).fields,
      );
      expect(arrival.changes(IList([hers]), suffixes), hers);
      final unpicked = arrival.copyWith(picked: const IListConst([]));
      expect(unpicked.changes(IList([hers]), suffixes), null);
    },
  );
}
