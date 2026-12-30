import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/store/connection.dart";
import "package:ownsecret/contacts/model/contacts.dart";
import "package:ownsecret/contacts/model/contacts_book.dart";
import "package:ownsecret/contacts/model/contacts_held.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/sync/store/watch.dart";

final contactsAsked = Event<void>();

final contactsSeen = Event<ContactsRecord>();

extension Booking on StateSource {
  ContactsBook? get contactsBook {
    final talking = read(vault);
    final held = read(session);
    return talking == null || held is! SessionSignedIn
        ? null
        : ContactsBook(
            vault: talking,
            keys: read(cipher),
            material: held.material,
            accountId: held.account.accountId,
          );
  }
}

final contacts = Store<ContactsHeld>.accum((ctx) {
  ctx.on(contactsAsked).restart((_) async* {
    final book = ctx.contactsBook;
    if (book == null) {
      yield (_) => const ContactsHeld.unknown();
      return;
    }
    try {
      final awaited = await book.fetch();
      yield (now) => now.seen(awaited);
    } on ShareRefusal catch (refusal) {
      yield (_) => ContactsHeld.unread(refusal.reason);
    } on VaultFailure catch (failure) {
      if (ctx.current is! ContactsRead) {
        yield (_) => ContactsHeld.unread(failure.reason);
      }
    } on Object catch (error) {
      yield (_) => ContactsHeld.unread(CallFailure.unforeseen(error));
    }
  });
  ctx
      .on(contactsSeen)
      .set(
        (record) => ctx.read(session) is SessionSignedIn
            ? ctx.current.seen(record)
            : ctx.current,
      );
  ctx.on(vault).run((_) => contactsAsked(ctx));
  ctx.on(session).run((_) => contactsAsked(ctx));
  ctx.on(syncOpened).run((_) => contactsAsked(ctx));
  contactsAsked(ctx);
  return const ContactsHeld.unknown();
});
