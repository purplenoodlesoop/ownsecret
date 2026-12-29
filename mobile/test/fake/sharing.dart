import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/contacts/store/digits.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/share/store/shares.dart";

import "entries.dart";
import "harness.dart";
import "holder_steps.dart";
import "steps.dart";

final class Sharing {
  const Sharing({
    required this.harness,
    required this.ann,
    required this.bob,
    required this.entryId,
  });

  static Future<Sharing> start({EntryContent? content, int seed = 9}) async {
    final harness = await Harness.start();
    final ann = await harness.holderOn("ann@example.org", name: "Hers");
    final bob = await harness.holderOn("bob@example.org", name: "His", seed: 2);
    return Sharing(
      harness: harness,
      ann: ann,
      bob: bob,
      entryId: await ann.device.saved(
        content ?? "Mail".named("Username", "ann"),
        seed,
      ),
    );
  }

  final Harness harness;

  final Holder ann;

  final Holder bob;

  final String entryId;

  Device get hers => ann.device;

  Device get his => bob.device;

  Scope sharesOn(Device device, {String? entry}) => device.scope.fork(
    overrides: <StoreOverride>{
      recipients,
      contacts,
      recipientDigits,
      openEntryId.overrideWith(Store<String>.accum((_) => entry ?? entryId)),
    },
  );

  Future<void> invited() async {
    inviteAsked(hers.scope, (entryId: entryId, email: bob.email));
    await his.untilInvited(
      (waiting) => waiting.any((one) => one.entryId == entryId),
    );
  }

  Future<void> accepted() async {
    await invited();
    invitationAccepted(his.scope, entryId);
    await his.untilListed(
      (listed) => listed.any((entry) => entry.entryId == entryId),
    );
  }
}
