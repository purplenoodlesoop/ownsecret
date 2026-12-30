import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/fill/model/arrival.dart";
import "package:ownsecret/fill/model/filler.dart";
import "package:ownsecret/fill/model/filling.dart";
import "package:ownsecret/fill/model/login_fields.dart";
import "package:ownsecret/fill/store/arrivals.dart";
import "package:ownsecret/fill/store/filling.dart";
import "package:ownsecret/fill/widget/filling_screen.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/entries.dart";
import "fake/filler.dart";
import "fake/harness.dart";
import "fake/screens.dart";
import "fake/steps.dart";

void main() {
  const tall = Size(2400, 5400);

  setUp(rootBundle.clear);

  const mail = EntryContent(
    name: "Mail",
    fields: IListConst([
      EntryField(key: "username", value: "ann"),
      EntryField(key: "password", value: "swordfish"),
      EntryField(key: "website", value: "https://mail.example.org"),
    ]),
  );

  const placeless = EntryContent(
    name: "forum.example.com",
    fields: IListConst([EntryField(key: "password", value: "tangerine")]),
  );

  const arrival = Arrival(
    id: "a",
    place: "example.org",
    host: "example.org",
    username: "ann",
    password: "changed",
  );

  Future<(Harness, Device)> started(HeldFiller filler) async {
    final harness = await Harness.start();
    final device = harness.device(filler: filler);
    await device.scope.signUpWith("ann@example.org");
    return (harness, device);
  }

  test("the copy follows the entries, and signing out takes it away", () async {
    final filler = HeldFiller();
    final (harness, device) = await started(filler);
    addTearDown(harness.stop);
    await device.saved(mail, 7);
    await Harness.waitUntil(
      () => filler.copy.value?.length == 1,
      "the copy never held the entry",
    );
    expect(filler.copy.value!.single.password, "swordfish");

    sessionWiped(device.scope);
    await Harness.waitUntil(
      () => filler.copy.value == null,
      "the copy outlived the account",
    );
  });

  test("nothing is copied while filling in is off", () async {
    final filler = HeldFiller(state: FillerState.off);
    final (harness, device) = await started(filler);
    addTearDown(harness.stop);
    await device.saved(mail, 7);
    await device.scope.until<Filling, Filling>(
      filling,
      where: (held) => held.state == FillerState.off,
    );
    expect(filler.writes, isEmpty);

    fillingAsked(device.scope);
    await Harness.waitUntil(
      () => filler.copy.value?.length == 1,
      "turning it on copied nothing",
    );
  });

  test("a locked app forgets what it copied, and leaves the copy", () async {
    final filler = HeldFiller();
    final (harness, device) = await started(filler);
    addTearDown(harness.stop);
    await device.saved(mail, 7);
    await device.scope.until<Filling, Filling>(
      filling,
      where: (held) => held.kept?.length == 1,
    );
    await device.scope.after<Filling, Filling>(
      filling,
      () => lockAsked(device.scope),
      where: (held) => held.kept == null,
    );
    expect(filler.copy.value, isNotNull);
  });

  testWidgets("a saved password changes its entry once agreed to", (
    tester,
  ) async {
    final filler = HeldFiller();
    final (harness, device) = (await tester.runAsync(() => started(filler)))!;
    await tester.runAsync(() => device.saved(mail, 7));
    filler.arrived.add(arrival);
    fillingLooked(device.scope);
    await tester.pumpWidget(device.showing(const FillingScreen()));
    await tester.settleUntil(() => "Show 1 password".drawn);
    expect(find.textContaining("Changes the password"), findsNothing);

    await tester.tap(find.text("Show 1 password"));
    await tester.settleUntil(() => "Change".drawn);
    expect(find.text("ann\nChanges the password of Mail"), findsOneWidget);
    expect(device.entriesHeld.single.content.password, "swordfish");

    await tester.tap(find.text("Change"));
    await tester.settleUntil(() => filler.settledAs.isNotEmpty);
    expect(device.entriesHeld.single.content.password, "changed");
    expect(filler.settledAs, {"a": null});
    await tester.settleUntil(() => !"Change".drawn);
    await tester.runAsync(harness.stop);
  });

  testWidgets("an entry with no website is given one from the list", (
    tester,
  ) async {
    final filler = HeldFiller();
    final (harness, device) = (await tester.runAsync(() => started(filler)))!;
    await tester.runAsync(() => device.saved(placeless, 7));
    tester.view.physicalSize = tall;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(device.showing(const FillingScreen()));
    await tester.settleUntil(() => "forum.example.com".drawn);
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).controller.text,
      "forum.example.com",
    );

    await tester.enterText(find.byType(EditableText), "not an address");
    await tester.pump();
    IconButton save() =>
        tester.widget(find.widgetWithIcon(IconButton, Icons.check_rounded));
    expect(save().onPressed, null);

    await tester.enterText(find.byType(EditableText), "https://example.com");
    await tester.pump();
    await tester.tap(find.byTooltip("Save website"));
    await tester.settleUntil(() => !"Entries with no website".drawn);
    expect(device.entriesHeld.single.content.sites.single.host, "example.com");
    await tester.runAsync(harness.stop);
  });

  testWidgets("websites that names give away are saved together, but for the "
      "refused and the changed", (tester) async {
    final filler = HeldFiller();
    final (harness, device) = (await tester.runAsync(() => started(filler)))!;
    await tester.runAsync(() async {
      for (final (at, name) in const [
        (1, "Discord"),
        (2, "GitHub"),
        (3, "Netflix"),
        (4, "Router"),
      ]) {
        await device.saved(placeless.copyWith(name: name), at);
      }
    });
    tester.view.physicalSize = tall;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(device.showing(const FillingScreen()));
    final refusing = find.byTooltip("Not this website");
    await tester.settleUntil(
      () => "Save all 3 websites".drawn && refusing.evaluate().length == 3,
    );

    await tester.tap(refusing.first);
    await tester.settleUntil(
      () => "Save all 2 websites".drawn && !"https://discord.com".drawn,
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, "https://netflix.com"),
      "https://films.example.org",
    );
    await tester.pump();

    await tester.tap(find.text("Save all 2 websites"));
    await tester.settleUntil(() => !"https://github.com".drawn);
    await tester.settleUntil(() => !"https://films.example.org".drawn);
    expect(
      {
        for (final entry in device.entriesHeld)
          entry.title: entry.content.sites.map((site) => site.host).join(),
      },
      {
        "Discord": "",
        "GitHub": "github.com",
        "Netflix": "films.example.org",
        "Router": "",
      },
    );
    await tester.runAsync(harness.stop);
  });

  testWidgets("a list that stops halfway says how much of it was saved, and "
      "goes on with the rest", (tester) async {
    final (harness, device) = (await tester.runAsync(
      () => started(HeldFiller()),
    ))!;
    final gitHub = (await tester.runAsync(() async {
      await device.saved(placeless.copyWith(name: "Netflix"), 1);
      return device.saved(placeless.copyWith(name: "GitHub"), 2);
    }))!;
    harness.world.refusing.add(gitHub);
    tester.view.physicalSize = tall;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(device.showing(const FillingScreen()));
    await tester.settleUntil(() => "Save all 2 websites".drawn);
    await tester.tap(find.text("Save all 2 websites"));
    await tester.settleUntil(() => "Go on: save 1 website".drawn);
    expect(
      find.textContaining("1 of 2 entries were saved, and 1 was not."),
      findsOneWidget,
    );

    harness.world.refusing.clear();
    await tester.tap(find.text("Go on: save 1 website"));
    await tester.settleUntil(() => "1 entry was saved.".drawn);
    expect(
      device.entriesHeld.every((entry) => entry.content.sites.isNotEmpty),
      isTrue,
    );
    await tester.runAsync(harness.stop);
  });
  testWidgets("a site that an entry was picked on is proposed for it", (
    tester,
  ) async {
    final filler = HeldFiller();
    final (harness, device) = (await tester.runAsync(() => started(filler)))!;
    final entryId = (await tester.runAsync(
      () => device.saved(placeless.copyWith(name: "GitHub"), 7),
    ))!;
    filler.picked.add(
      Pick(
        app: "https://git.example.org",
        name: "git.example.org",
        entryId: entryId,
      ),
    );
    fillingLooked(device.scope);
    await tester.pumpWidget(device.showing(const FillingScreen()));
    await tester.settleUntil(() => "https://git.example.org".drawn);
    expect("https://github.com".drawn, isFalse);
    await tester.runAsync(harness.stop);
  });

  test("a discarded password is forgotten and changes nothing", () async {
    final filler = HeldFiller()..arrived.add(arrival);
    final (harness, device) = await started(filler);
    addTearDown(harness.stop);
    await device.saved(mail, 7);
    arrivalsAsked(device.scope);
    await device.scope.until<Arrivals, ArrivalsOpened>(arrivals);
    arrivalDiscarded(device.scope, arrival.id);
    await device.scope.until<Arrivals, ArrivalsOpened>(
      arrivals,
      where: (held) => held.held.isEmpty,
    );
    expect(filler.settledAs, {"a": null});
    expect(device.entriesHeld.single.content.password, "swordfish");
  });
}
