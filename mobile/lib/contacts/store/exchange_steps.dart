import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/contacts/model/contacts_book.dart";
import "package:ownsecret/contacts/model/exchange.dart";
import "package:ownsecret/contacts/model/exchanging.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

extension ExchangeSteps on StoreAcc<Exchanging> {
  Stream<Edit<Exchanging>> taking(Iterable<VaultInvitation> waiting) async* {
    final book = contactsBook;
    if (book == null) {
      return;
    }
    for (final one in waiting.where((one) => one.commitment.length > 0)) {
      yield* _settling(
        one.opening.length == 0
            ? Exchanging.answered(one.entryId, one.commitment)
            : Exchanging.learned(one.entryId, one.commitment),
        () => one.opening.length == 0
            ? _answering(book, one)
            : _learning(book, one),
      );
    }
  }

  Stream<Edit<Exchanging>> revealing(
    String entryId,
    Iterable<pb.Recipient> recipients,
  ) async* {
    final book = contactsBook;
    final answered = recipients
        .where((one) => !one.accepted && one.shareAnswer.isNotEmpty)
        .toList();
    if (book == null || answered.isEmpty) {
      return;
    }
    final ContactsBook(:vault) = book;
    try {
      final held = (await book.fetch()).contacts;
      for (final one in answered) {
        final sent = held.sentFor(entryId, one.email);
        if (sent != null) {
          yield* _settling(
            Exchanging.revealed(entryId, one.email, sent.opening),
            () async {
              await vault.reveal(
                entryId: entryId,
                email: one.email,
                opening: sent.opening,
              );
              contactsSeen(
                this,
                await book.change(
                  (fresh) => fresh.knowing(one.email, sent.identity),
                ),
              );
            },
          );
        }
      }
    } on Exception catch (failure) {
      yield* _failing(failure);
    }
  }

  Stream<Edit<Exchanging>> catchingUp() async* {
    final book = contactsBook;
    if (book == null) {
      return;
    }
    try {
      final held = (await book.fetch()).contacts;
      for (final entryId in held.unanswered.map((one) => one.entryId).toSet()) {
        final standing = await _standing(book.vault, entryId);
        if (standing != null) {
          yield* revealing(entryId, standing);
        }
      }
    } on Exception catch (failure) {
      yield* _failing(failure);
    }
  }

  Future<Iterable<pb.Recipient>?> _standing(Vault vault, String entryId) async {
    try {
      return (await vault.sharesOf(entryId)).recipients;
    } on VaultFailure catch (failure) {
      if (failure.problem == VaultProblem.unreachable) {
        rethrow;
      }
      return null;
    }
  }

  Future<void> _answering(ContactsBook book, VaultInvitation one) async {
    final owner = await book.keys.identified(one.fromIdentityKey);
    final record = await book.change(
      (fresh) => fresh.taking(
        Taken(
          entryId: one.entryId,
          fromEmail: one.fromEmail.toLowerCase(),
          ownerIdentityKey: owner.classical,
          ownerFingerprint: owner.fingerprint,
          commitment: one.commitment,
          answer: book.keys.mintAnswer(),
        ),
      ),
    );
    contactsSeen(this, record);
    final taken = record.contacts.takenFor(one.entryId, one.commitment);
    if (taken != null) {
      await book.vault.answer(entryId: one.entryId, answer: taken.answer);
    }
  }

  Future<void> _learning(ContactsBook book, VaultInvitation one) async {
    if (!await book.keys.opens(one.opening, one.commitment)) {
      return;
    }
    contactsSeen(
      this,
      await book.change((fresh) {
        final taken = fresh.takenFor(one.entryId, one.commitment);
        return taken == null
            ? fresh
            : fresh.knowing(one.fromEmail, taken.owner);
      }),
    );
  }

  Stream<Edit<Exchanging>> _settling(
    String step,
    Future<void> Function() act,
  ) async* {
    if (current.has(step)) {
      return;
    }
    try {
      await act();
      yield (now) => now.withDone(step);
    } on Exception catch (failure) {
      if (failure is VaultFailure &&
          failure.problem == VaultProblem.noSuchAccount) {
        yield (now) => now.withDone(step);
        return;
      }
      yield* _failing(failure);
    }
  }

  Stream<Edit<Exchanging>> _failing(Exception failure) async* {
    switch (failure) {
      case VaultFailure(problem: VaultProblem.unreachable, :final reason):
        reachObserved(this, Reach.unreachable(reason));
      case VaultFailure(:final reason):
        yield (now) => now.failedWith(reason);
      case ShareRefusal(:final reason):
        yield (now) => now.failedWith(reason);
      default:
        yield (now) => now.failedWith(CallFailure.refusedReason);
    }
  }
}
