import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/renewal/model/renewal_ask.dart";

import "fake/entries.dart";
import "fake/filler.dart";
import "fake/harness.dart";
import "fake/steps.dart";
import "support_move.dart";

void main() {
  const hers = {"swordfish", "tuna", "salmon"};

  Set<String> passwords(HeldFiller filler) => {
    ...?filler.copy.value?.map((login) => login.password),
  };

  Future<void> until(HeldFiller filler, Set<String> held) => Harness.waitUntil(
    () =>
        passwords(filler).length == held.length &&
        passwords(filler).containsAll(held),
    "the copy never held $held, but ${passwords(filler)}",
  );

  test("what is filled in follows an account through its move", () async {
    final family = await Family.made();
    final onFirst = HeldFiller();
    final onSecond = HeldFiller();
    final first = family.first.started(filler: onFirst);
    final second = family.second.started(filler: onSecond);
    await until(onFirst, hers);
    await until(onSecond, hers);
    await family.untilRenewed(family.ann, 2);

    expect(await first.moves(family.ann), const RenewalAsk.held());
    await second.untilMoved();
    for (final filler in [onFirst, onSecond]) {
      expect(
        filler.writes.skipWhile((copy) => copy.length < hers.length),
        everyElement(hasLength(hers.length)),
      );
    }

    final changed = "Wifi".named("Password", "trout");
    entrySaved(first.scope, (entryId: "wifi", content: changed));
    await until(onFirst, {"swordfish", "trout", "salmon"});
    await until(onSecond, {"swordfish", "trout", "salmon"});
    expect(
      first.entriesHeld
          .firstWhere((entry) => entry.entryId == "wifi")
          .entryKey
          .isFormer,
      isFalse,
    );
  });

  test("a device the move has left behind keeps filling in what it had, until "
      "it is given the new keys", () async {
    final family = await Family.made();
    final before = family.second.started();
    await before.untilReading([Family.bank, Family.wifi, Family.shop]);
    final first = family.first.started();
    await family.untilRenewed(family.ann, 2);
    await before.dispose();
    await first.moves(family.ann);
    await first.untilReading([Family.bank, Family.wifi, Family.shop]);

    final filler = HeldFiller();
    final away = family.second.started(filler: filler, reachable: false);
    await until(filler, hers);
    final moved = first.entriesHeld.firstWhere((one) => one.entryId == "wifi");
    entryListed(away.scope, moved.sealed);
    await away.scope.until<Entries, EntriesRead>(
      entries,
      where: (held) => held.unopened.length == 1,
    );
    await away.untilListed((held) => held.length == 2);
    await pumpEventQueue();
    expect(passwords(filler), hers);
    await away.dispose();

    final back = family.second.started(filler: filler);
    await back.untilMoved();
    entrySaved(first.scope, (
      entryId: "wifi",
      content: "Wifi".named("Password", "trout"),
    ));
    await until(filler, {"swordfish", "trout", "salmon"});
  });
}
