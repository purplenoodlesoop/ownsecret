import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/entries/widget/entry_screen.dart";
import "package:ownsecret/entries/widget/value_field.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/store/shares.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/screens.dart";
import "fake/steps.dart";

final class Stage {
  const Stage({
    required this.harness,
    required this.ann,
    required this.bob,
    required this.entryId,
  });

  final Harness harness;

  final Holder ann;

  final Holder bob;

  final String entryId;

  Device get hers => ann.device;

  Device get his => bob.device;

  Future<Device> unreachable() async {
    final gone = harness.device(store: hers.store, reachable: false);
    await gone.scope.until<Reach, ReachUnreachable>(reach);
    return gone;
  }

  Future<Device> anotherInvited({required int seed, required int saved}) async {
    final second = harness.device(name: "Another", seed: seed);
    await second.scope.joinAs(his.scope, "bob@example.org");
    final entryId = await hers.saved("Bank".named(), saved);
    inviteAsked(hers.scope, (entryId: entryId, email: "bob@example.org"));
    await second.untilInvited((held) => held.length == 1);
    return second;
  }
}

extension EntryStage on WidgetTester {
  static const sharedRow = "1 field · Shared with you";

  static Finder get valueField => find.byType(ValueField);

  static Finder get unreachableNotice => find.descendant(
    of: find.byType(Notice),
    matching: find.text(CallFailure.unreachableReason),
  );

  Future<Stage> staged() async => (await runAsync(() async {
    final harness = await Harness.start();
    final ann = await harness.holderOn("ann@example.org", name: "Hers");
    final bob = await harness.holderOn("bob@example.org", name: "His", seed: 2);
    final entryId = await ann.device.saved(
      "Mail".named("Username", "swordfish"),
      40,
    );
    await bob.device.saved("".named(), 41);
    inviteAsked(ann.device.scope, (entryId: entryId, email: bob.email));
    await bob.device.untilInvited((waiting) => waiting.length == 1);
    invitationAccepted(bob.device.scope, entryId);
    await bob.device.untilListed((listed) => listed.length == 2);
    return Stage(harness: harness, ann: ann, bob: bob, entryId: entryId);
  }))!;

  Future<void> leave(Stage stage) => runAsync(stage.harness.stop);

  EditableText fieldAt(int at) =>
      widget<EditableText>(find.byType(EditableText).at(at));

  String shownAt(int at) => fieldAt(at).controller
      .buildTextSpan(
        context: element(find.byType(EditableText).at(at)),
        withComposing: false,
      )
      .toPlainText();

  bool get saveOffered =>
      find.text("Save").evaluate().isNotEmpty &&
      widget<FilledButton>(find.widgetWithText(FilledButton, "Save"))
              .onPressed !=
          null;

  Future<void> changing(Stage stage) async {
    await open(stage.hers.scope, EntryScreen(entryId: stage.entryId));
    await tap(find.text("Change"));
    await pumpAndSettle();
  }

  bool pressable(String tooltip) =>
      widget<IconButton>(
        find.ancestor(
          of: find.byTooltip(tooltip),
          matching: find.byType(IconButton),
        ),
      ).onPressed !=
      null;
}
