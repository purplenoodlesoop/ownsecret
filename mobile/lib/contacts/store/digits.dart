import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/contacts/model/digits.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";

final invitationDigitsCounted = Event<void>();

final recipientDigitsCounted = Event<void>();

final invitationDigits = Store<IMap<String, String>>.accum((ctx) {
  ctx.on(invitationDigitsCounted).restart((_) async* {
    final material = ctx.read(session).held;
    final next = material == null
        ? const IMapConst<String, String>({})
        : await ctx
              .read(cipher)
              .invitationDigitsOf(
                own: await ctx
                    .read(cipher)
                    .identified(material.recovery.signingKey),
                contacts: ctx.read(contacts).contacts,
                waiting: ctx.read(entries).waiting,
              );
    yield (_) => next;
  });
  ctx.on(entries).run((_) => invitationDigitsCounted(ctx));
  ctx.on(contacts).run((_) => invitationDigitsCounted(ctx));
  invitationDigitsCounted(ctx);
  return const IMapConst<String, String>({});
});

final recipientDigits = Store<IMap<String, String>>.accum((ctx) {
  ctx.on(recipientDigitsCounted).restart((_) async* {
    final material = ctx.read(session).held;
    final next = switch ((material, ctx.read(recipients))) {
      (final held?, RecipientsKnown(:final entryId, held: final standing)) =>
        await ctx
            .read(cipher)
            .recipientDigitsOf(
              own: await ctx.read(cipher).identified(held.recovery.signingKey),
              contacts: ctx.read(contacts).contacts,
              entryId: entryId,
              recipients: standing,
            ),
      _ => const IMapConst<String, String>({}),
    };
    yield (_) => next;
  });
  ctx.on(recipients).run((_) => recipientDigitsCounted(ctx));
  ctx.on(contacts).run((_) => recipientDigitsCounted(ctx));
  recipientDigitsCounted(ctx);
  return const IMapConst<String, String>({});
});
