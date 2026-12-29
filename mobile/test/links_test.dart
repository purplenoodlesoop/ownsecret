import "dart:convert";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/link/model/link_address.dart";
import "package:ownsecret/link/model/link_page.dart";
import "package:ownsecret/link/store/linking.dart";
import "package:ownsecret/share/store/shares.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/linking.dart";
import "fake/sharing.dart";
import "fake/steps.dart";

void main() {
  Future<Sharing> started() async {
    final given = await Sharing.start();
    addTearDown(given.harness.stop);
    return given;
  }

  group("a link the owner makes", () {
    test("opens the entry for a caller holding no account", () async {
      final Sharing(:harness, :hers, :entryId) = await started();
      final address = await hers.linked(entryId);
      expect(
        await harness.opened(address),
        LinkPage.opened("Mail".named("Username", "ann")),
      );
    });

    test("leaves the server nothing that opens the entry", () async {
      final Sharing(:harness, :hers, :entryId) = await started();
      final address = await hers.linked(entryId);
      await harness.opened(address);
      final secret = address.secret.value;
      final written = base64Url.encode(secret).replaceAll("=", "");
      final row = harness.world.links[address.linkId]!;
      expect(row.sealedSecret.holds(secret), isFalse);
      expect(row.sealedEntryKey.holds(secret), isFalse);
      expect(harness.world.opened, [address.linkId]);
      expect(
        Uri.parse(address.text).removeFragment().toString(),
        isNot(contains(written)),
      );
      expect(Uri.parse(address.text).fragment, contains(written));
    });

    test("opens what the owner saves after it was made", () async {
      final Sharing(:harness, :hers, :entryId) = await started();
      final address = await hers.linked(entryId);
      entrySaved(hers.scope, (
        entryId: entryId,
        content: "Mail".named("Username", "ann.b"),
      ));
      await hers.untilListed(
        (held) => held.single.content == "Mail".named("Username", "ann.b"),
      );
      expect(
        await harness.opened(address),
        LinkPage.opened("Mail".named("Username", "ann.b")),
      );
    });

    test(
      "stands beside the others, and revoking one leaves the rest",
      () async {
        final Sharing(:harness, :ann, :hers, :entryId) = await started();
        final first = await hers.linked(entryId);
        final second = await hers.linked(entryId);
        expect(harness.world.linksOf((ann.email, entryId)).length, 2);
        linkRevokeAsked(hers.scope, (entryId: entryId, linkId: first.linkId));
        await Harness.waitUntil(
          () => harness.world.links.length == 1,
          "the link was never revoked",
        );
        expect(await harness.opened(first), const LinkPage.nothing());
        expect(
          await harness.opened(second),
          LinkPage.opened("Mail".named("Username", "ann")),
        );
      },
    );

    test(
      "once revoked, opens nothing saved after, whatever is served",
      () async {
        final Sharing(:harness, :hers, :entryId) = await started();
        final address = await hers.linked(entryId);
        final kept = harness.world.links[address.linkId]!;
        linkRevokeAsked(hers.scope, (entryId: entryId, linkId: address.linkId));
        await Harness.waitUntil(
          () => harness.world.links.isEmpty,
          "the link was never revoked",
        );
        entrySaved(hers.scope, (
          entryId: entryId,
          content: "Mail".named("Username", "later"),
        ));
        await hers.untilListed(
          (held) => held.single.content == "Mail".named("Username", "later"),
        );
        harness.world.links[address.linkId] = kept;
        expect(await harness.opened(address), const LinkPage.nothing());
      },
    );

    test("goes on opening once a share is revoked or withdrawn", () async {
      final Sharing(:harness, :ann, :bob, :hers, :his, :entryId, :accepted) =
          await started();
      final address = await hers.linked(entryId);
      await accepted();
      revokeAsked(hers.scope, (entryId: entryId, email: bob.email));
      await his.untilListed((held) => held.isEmpty);
      await Harness.waitUntil(
        () => harness.world.sharedOf((ann.email, entryId)).isEmpty,
        "the share was never revoked",
      );
      expect(
        await harness.opened(address),
        LinkPage.opened("Mail".named("Username", "ann")),
      );
    });

    test("opens nothing once the entry is deleted", () async {
      final Sharing(:harness, :hers, :entryId) = await started();
      final address = await hers.linked(entryId);
      entryDeleted(hers.scope, entryId);
      await hers.untilListed((held) => held.isEmpty);
      expect(await harness.opened(address), const LinkPage.nothing());
    });

    test("is nothing a recipient of the entry can list", () async {
      final Sharing(:hers, :his, :entryId, :accepted) = await started();
      await hers.linked(entryId);
      await accepted();
      await expectLater(
        his.scope.read(vault)!.sharesOf(entryId),
        throwsA(isA<VaultFailure>()),
      );
    });

    test("a link never made opens nothing", () async {
      final Sharing(:harness) = await started();
      expect(
        await harness.opened(
          LinkAddress.on(
            Harness.server,
            linkId: "never-made",
            secret: Harness.cipher.mintKey(),
          ),
        ),
        const LinkPage.nothing(),
      );
    });
  });
}

extension on List<int> {
  bool holds(List<int> part) =>
      Iterable<int>.generate(length - part.length + 1).any(
        (at) =>
            Iterable<int>.generate(part.length)
                .every((offset) => this[at + offset] == part[offset]),
      );
}
