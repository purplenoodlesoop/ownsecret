import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/entries/widget/clipboard.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/widget/shares_screen.dart";

import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/screens.dart";
import "fake/steps.dart";
import "support_screens_app.dart";
import "support_screens_link.dart";

extension on Harness {
  Future<(Device, String)> anEntry() async {
    final ann = await holderOn("ann@example.org", name: "Hers");
    final entryId = VaultEntry.mintId(Random(81));
    entrySaved(ann.device.scope, (
      entryId: entryId,
      content: const EntryContent(name: "Mail"),
    ));
    await ann.device.untilListed((listed) => listed.length == 1);
    return (ann.device, entryId);
  }
}

void main() {
  testWidgets("a link is made beside inviting, and copied marked sensitive", (
    tester,
  ) async {
    final copied = tester.copiesTaken();
    final harness = (await tester.runAsync(Harness.start))!;
    final (hers, entryId) = (await tester.runAsync(harness.anEntry))!;
    await tester.pumpWidget(
      hers.scope.fork().holding(SharesScreen(entryId: entryId)),
    );
    reachObserved(hers.scope, const Reach.reachable());
    await tester.settleUntil(
      () => "This entry is not shared with anyone.".drawn,
    );
    expect(find.text("Invite by address"), findsOne);
    await tester.tap(find.text("Make a link"));
    await tester.settleUntil(() => "Link made".drawn);
    await tester.tap(find.text("Copy link"));
    await tester.frames();
    expect(copied.single.method, SensitiveClipboard.copyMethod);
    final text = copied.single.arguments as String;
    expect(Uri.parse(text).fragment, startsWith("link/"));
    await tester.settleUntil(
      () => find.byTooltip("Copy link").evaluate().isNotEmpty,
    );
    expect(find.textContaining("Link made "), findsOne);
    await tester.ensureVisible(find.byTooltip("Copy link"));
    await tester.frames();
    await tester.tap(find.byTooltip("Copy link"));
    await tester.settleUntil(() => copied.length == 2);
    expect(copied.last.arguments, text);
    await tester.closeApp(harness);
  });

  testWidgets("revoking a link says what it does not take back", (
    tester,
  ) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final (hers, entryId) = (await tester.runAsync(harness.anEntry))!;
    await tester.pumpWidget(
      hers.scope.fork().holding(SharesScreen(entryId: entryId)),
    );
    reachObserved(hers.scope, const Reach.reachable());
    await tester.frames();
    await tester.tap(find.text("Make a link"));
    await tester.settleUntil(
      () =>
          find.byTooltip("Revoke link").evaluate().isNotEmpty &&
          hers.entriesHeld.single.version > 1,
    );
    await tester.ensureVisible(find.byTooltip("Revoke link"));
    await tester.frames();
    await tester.tap(find.byTooltip("Revoke link"));
    await tester.frames();
    expect(find.text("Revoke this link?"), findsOne);
    expect(
      find.textContaining("does not take back anything its holder has"),
      findsOne,
    );
    await tester.tap(find.text("Cancel"));
    await tester.frames();
    expect(find.byTooltip("Revoke link"), findsOne);
    expect(harness.world.links.length, 1);
    await tester.closeApp(harness);
  });

  testWidgets("with the server unreachable, links are neither made nor "
      "revoked, and the reason is on screen", (tester) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final (hers, entryId) = (await tester.runAsync(harness.anEntry))!;
    await tester.pumpWidget(
      hers.scope.fork().holding(SharesScreen(entryId: entryId)),
    );
    reachObserved(hers.scope, const Reach.reachable());
    await tester.frames();
    await tester.tap(find.text("Make a link"));
    await tester.settleUntil(
      () =>
          find.byTooltip("Revoke link").evaluate().isNotEmpty &&
          hers.entriesHeld.single.version > 1,
    );
    reachObserved(
      hers.scope,
      const Reach.unreachable("Cannot reach the server."),
    );
    await tester.frames();
    expect(find.text("Cannot reach the server."), findsOne);
    expect(
      tester
          .widget<IconButton>(
            find.ancestor(
              of: find.byIcon(Icons.link_off),
              matching: find.byType(IconButton),
            ),
          )
          .onPressed,
      isNull,
    );
    expect(
      tester
          .widget<ButtonStyleButton>(
            find.ancestor(
              of: find.text("Make a link"),
              matching: find.bySubtype<ButtonStyleButton>(),
            ),
          )
          .onPressed,
      isNull,
    );
    await tester.closeApp(harness);
  });
}
