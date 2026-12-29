import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/devices/model/cut_off.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/share/model/share.dart";

import "fake/entries.dart";
import "fake/exchange_steps.dart";
import "fake/harness.dart";
import "fake/held.dart";
import "fake/sharing.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

void main() {
  Future<Sharing> exchanged() async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    await given.invited();
    await given.digitsOf(given.bob.email);
    await given.bothRemember();
    return given;
  }

  test("an account that cuts a device off is still invited, either way "
      "round, with no digits and no error", () async {
    final given = await exchanged();
    final Sharing(:harness, :ann, :bob, :hers, :his) = given;
    final other = harness.device(name: "His too", seed: 7);
    await other.scope.joinAs(his.scope, bob.email);
    his.scope.cutOffWith(await his.theOther(), bob.phrase.text);
    await Harness.waitUntil(
      () => harness.world.byEmail(bob.email)!.devices.length == 1,
      "his other device was never cut off",
    );
    await his.scope.until<CutOff, CutOffNone>(cutOff);
    expect(harness.world.proofs[bob.email], isNotEmpty);

    final second = await hers.saved("Bank".named("Pin", "1"), 11);
    expect(await given.invitedFrom(hers, second, bob.email), isA<InviteIdle>());
    expect(given.shareOf(ann.email, second, bob.email)!.commitment, isEmpty);
    final waiting = await his.untilInvited((held) => held.length == 2);
    expect(waiting.map((one) => one.name), containsAll(["Mail", "Bank"]));

    final his0 = await his.saved("Shop".named("User", "bob"), 12);
    expect(await given.invitedFrom(his, his0, ann.email), isA<InviteIdle>());
    expect(given.shareOf(bob.email, his0, ann.email)!.commitment, isEmpty);
    await hers.untilInvited((held) => held.length == 1);
    await other.dispose();
  });

  test("a share made without the exchange stays readable, and the first "
      "invitation between the two after it shows digits", () async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    final Sharing(:harness, :ann, :bob, :hers, :his, :entryId) = given;
    final hisKey = Bytes.of(harness.world.byEmail(bob.email)!.accountKey);
    final entryKey = hers.entriesHeld.single.entryKey;
    const keys = Harness.cipher;
    harness.world.shares[(ann.email, entryId)] = {
      bob.email: FakeShare(
        sealedEntryKey: (await keys.sealEntryKey(
          hisKey,
          entryKey,
          entryId,
        )).value,
        sealedName: (await keys.sealEntryName(
          hisKey,
          entryKey,
          entryId,
          "Mail",
        )).value,
        sharedAt: harness.world.now,
        accepted: true,
      ),
    };
    harness.world.tellShared(
      (ann.email, entryId),
      bob.email,
      harness.world.sharedOf((ann.email, entryId))[bob.email]!,
    );
    final read = await his.untilListed((held) => held.length == 1);
    expect(read.single.content, "Mail".named("Username", "ann"));

    entrySaved(hers.scope, (
      entryId: entryId,
      content: "Mail".named("Username", "ann again"),
    ));
    final resealed = await his.untilListed(
      (held) => held.single.version > read.single.version,
    );
    expect(resealed.single.content, "Mail".named("Username", "ann again"));

    final second = await hers.saved("Bank".named("Pin", "1"), 11);
    expect(await given.invitedFrom(hers, second, bob.email), isA<InviteIdle>());
    expect(given.shareOf(ann.email, second, bob.email)!.commitment, isNotEmpty);
    final shares = given.sharesOn(hers, entry: second);
    final digits = await given.hersFor(shares, bob.email);
    expect(digits.length, Cipher.codeDigits);
    expect(await given.hisFor(his, second), digits);
  });
}
