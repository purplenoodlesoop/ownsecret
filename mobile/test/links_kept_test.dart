import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/devices/store/leaving.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/link/model/link_page.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/store/shares.dart";
import "package:ownsecret/transfer/model/transfer.dart";

import "fake/entries.dart";
import "fake/holder_steps.dart";
import "fake/linking.dart";
import "fake/sharing.dart";
import "fake/steps.dart";
import "fake/transferring.dart";
import "support_flows_harness.dart";

void main() {
  Future<Sharing> started() async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    return given;
  }

  final mail = LinkPage.opened("Mail".named("Username", "ann"));

  group("a link goes on opening the entry", () {
    test("once an invitation is withdrawn", () async {
      final Sharing(:harness, :bob, :hers, :his, :entryId, :invited) =
          await started();
      final address = await hers.linked(entryId);
      await invited();
      revokeAsked(hers.scope, (entryId: entryId, email: bob.email));
      await his.untilInvited((waiting) => waiting.isEmpty);
      expect(await harness.opened(address), mail);
    });

    test("once the user it was shared with drops it", () async {
      final Sharing(:harness, :hers, :his, :entryId, :accepted) =
          await started();
      final address = await hers.linked(entryId);
      await accepted();
      final before = hers.entriesHeld.single.version;
      shareDropped(his.scope, entryId);
      await his.untilListed((held) => held.isEmpty);
      await hers.untilListed((held) => held.single.version > before);
      expect(await harness.opened(address), mail);
    });

    test("copied again after one of the owner's devices is cut off", () async {
      final harness = await HarnessFlows.started();
      final (first, second, phrase) = await harness.twoDevices();
      final entryId = await first.saved("Mail".named("Username", "ann"), 71);
      await first.linked(entryId);
      first.scope.cutOffWith(await first.theOther(), phrase.text);
      await first.scope.until<Session, SessionSignedIn>(
        session,
        where: (held) => held.material.count > KeyMaterial.firstCount,
      );
      final standing = await first.scope.read(vault)!.sharesOf(entryId);
      final again = await first.copiedAgain(standing.links.single);
      expect(await harness.opened(again!), mail);
      await second.dispose();
    });
  });

  group("a link opens nothing", () {
    test("once its owner's account is deleted", () async {
      final Sharing(:harness, :hers, :entryId) = await started();
      final address = await hers.linked(entryId);
      accountDeleted(hers.scope);
      await hers.scope.until<Session, SessionSignedOut>(session);
      expect(await harness.opened(address), const LinkPage.nothing());
    });
  });

  group("an export", () {
    test("carries no link, and its entry arrives with none", () async {
      final given = await Transferring.start();
      addTearDown(given.harness.stop);
      final Transferring(:ann, :hers, :his, :hersHolding, :hersExported) =
          given;
      final entryId = await hersHolding("Mail");
      await hers.linked(entryId);
      his.imports.picked.value = await hersExported();
      expect(
        await given.hisImport(ann.phrase.text),
        const Transfer.done("One entry imported."),
      );
      await his.untilListed((held) => held.length == 1);
      final theirs = await his.scope.read(vault)!.sharesOf(entryId);
      expect(theirs.links, isEmpty);
      expect(theirs.recipients, isEmpty);
    });
  });
}
