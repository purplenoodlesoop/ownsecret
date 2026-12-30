import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/entries/model/holding.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/holders.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/finishing/store/finishing.dart";
import "package:ownsecret/gen/ownsecret/v1/share.pb.dart" as share;
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/inviting.dart";
import "package:ownsecret/share/store/revoking.dart";
import "package:ownsecret/sync/store/watch.dart";

final recipientsAsked = Event<String>();

final inviteAsked = Event<({String entryId, String email})>();

final revokeAsked = Event<({String entryId, String email})>();

final inviteAnewAsked = Event<({String entryId, String email})>();

final inviteForgotten = Event<void>();

final recipients = Store<Recipients>.accum((ctx) {
  ctx.on(recipientsAsked).restart((entryId) async* {
    final talking = ctx.read(vault);
    if (talking == null) {
      return;
    }
    yield (_) => const Recipients.asking();
    try {
      final standing = await talking.sharesOf(entryId);
      ctx._seen(entryId, standing);
      yield (_) => Recipients.known(
        entryId: entryId,
        held: standing.recipients.toIList(),
        links: standing.links.toIList(),
      );
    } on VaultFailure catch (failure) {
      yield (_) => Recipients.unknown(failure.reason);
    } on Object catch (error) {
      yield (_) => Recipients.unknown(CallFailure.unforeseen(error));
    }
  });

  ctx.on(syncChanged).parallel((change) async* {
    if ((change.change, ctx.current)
        case (
          WatchResponseChangeSharesWritten(sharesWritten: final seen),
          RecipientsKnown(:final entryId),
        )
        when entryId == seen.entryId) {
      yield (_) => Recipients.known(
        entryId: entryId,
        held: seen.recipients.toIList(),
        links: seen.links.toIList(),
      );
    }
  });

  final open = ctx.read(openEntryId);
  if (open.isNotEmpty) {
    recipientsAsked(ctx, open);
  }
  return const Recipients.asking();
});

extension on StoreAcc<Recipients> {
  void _seen(String entryId, share.ListSharesResponse standing) {
    final entry = read(entries).entry(entryId, shared: false);
    if (entry == null || read(holders).containsKey(entryId)) {
      return;
    }
    holdersSeen(this, (
      entryId: entryId,
      holding: Holding.of(
        entry.entryKey,
        recipients: standing.recipients,
        links: standing.links,
      ),
    ));
  }
}

final invite = Store<Invite>.accum((ctx) {
  ctx.on(inviteAsked).drop((asked) async* {
    yield (_) => const Invite.working();
    final awaited = await ctx.finishingOff(
      () => ctx.inviting(asked.entryId, asked.email),
    );
    yield (_) => awaited;
  });

  ctx.on(inviteAnewAsked).drop((asked) async* {
    yield (_) => const Invite.working();
    final awaited = await ctx.finishingOff(
      () => ctx.inviting(asked.entryId, asked.email, anew: true),
    );
    yield (_) => awaited;
  });

  ctx.on(revokeAsked).drop((asked) async* {
    yield (_) => const Invite.working();
    final awaited = await ctx.finishingOff(
      () => ctx.revoking(asked.entryId, asked.email),
    );
    yield (_) => awaited;
  });

  ctx.on(inviteForgotten).set((_) => const Invite.idle());

  return const Invite.idle();
});
