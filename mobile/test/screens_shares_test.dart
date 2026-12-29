import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/share/store/shares.dart";
import "package:ownsecret/share/widget/shares_screen.dart";

import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/screens.dart";
import "fake/steps.dart";
import "support_screens_app.dart";

extension on Harness {
  Future<(Device, String)> sharedEntry({bool taken = false}) async {
    final ann = await holderOn("ann@example.org", name: "Hers");
    final bob = await holderOn("bob@example.org", name: "His", seed: 2);
    final entryId = VaultEntry.mintId(Random(61));
    entrySaved(ann.device.scope, (
      entryId: entryId,
      content: const EntryContent(name: "Mail"),
    ));
    await ann.device.untilListed((listed) => listed.length == 1);
    inviteAsked(ann.device.scope, (entryId: entryId, email: bob.email));
    await bob.device.untilInvited((waiting) => waiting.length == 1);
    if (taken) {
      invitationAccepted(bob.device.scope, entryId);
      await bob.device.untilListed((listed) => listed.length == 1);
    }
    return (ann.device, entryId);
  }
}

void main() {
  testWidgets("says what revoking a share does not take back", (tester) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final shared = await tester.runAsync(harness.sharedEntry);
    final (hers, entryId) = shared!;
    await tester.pumpWidget(hers.scope.holding(SharesScreen(entryId: entryId)));
    await tester.settleUntil(() => "Invitation waiting".drawn);
    expect(find.text("Invitation waiting"), findsOne);
    await tester.tap(find.byTooltip("Withdraw"));
    await tester.frames();
    expect(find.text("Withdraw this invitation?"), findsOne);
    expect(
      find.textContaining("No field of the entry ever reached them"),
      findsOne,
    );
    await tester.tap(find.text("Cancel"));
    await tester.frames();
    expect(find.text("Invitation waiting"), findsOne);
    await tester.closeApp(harness);
  });

  testWidgets("says what revoking an accepted share does not take back", (
    tester,
  ) async {
    final harness = (await tester.runAsync(Harness.start))!;
    final shared = await tester.runAsync(
      () => harness.sharedEntry(taken: true),
    );
    final (hers, entryId) = shared!;
    await tester.pumpWidget(hers.scope.holding(SharesScreen(entryId: entryId)));
    await tester.settleUntil(() => "bob@example.org".drawn);
    expect(find.text("Invitation waiting"), findsNothing);
    await tester.tap(find.byTooltip("Revoke"));
    await tester.frames();
    expect(find.text("Revoke this share?"), findsOne);
    expect(
      find.textContaining("does not take back anything they have already read"),
      findsOne,
    );
    await tester.tap(find.text("Cancel"));
    await tester.frames();
    expect(find.text("bob@example.org"), findsOne);
    await tester.closeApp(harness);
  });
}
