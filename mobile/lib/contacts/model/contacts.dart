import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/identified.dart";
import "package:ownsecret/contacts/model/exchange.dart";

part "contacts.freezed.dart";
part "contacts.g.dart";

typedef Shown = ({String email, Identified identity});

@freezed
abstract class Contacts with _$Contacts {
  const factory Contacts({
    @Default(ISetConst<String>({})) ISet<String> invited,
    @Default(IListConst<Known>([])) IList<Known> known,
    @Default(IListConst<Sent>([])) IList<Sent> sent,
    @Default(IListConst<Taken>([])) IList<Taken> taken,
    @Default(IListConst<Known>([])) IList<Known> met,
  }) = _Contacts;

  const Contacts._();

  factory Contacts.fromJson(Map<String, Object?> json) =>
      _$ContactsFromJson(json);

  factory Contacts.startingFrom(Iterable<String> invitedEmails) =>
      Contacts(invited: invitedEmails.map((one) => one.toLowerCase()).toISet());

  static const empty = Contacts();

  Identified? knownAs(String email) => known._of(email);

  Sent? sentFor(String entryId, String email) =>
      sent.where((one) => one.isFor(entryId, email)).lastOrNull;

  Taken? takenFor(String entryId, Bytes commitment) =>
      taken.where((one) => one.isFor(entryId, commitment)).firstOrNull;

  Identified? rememberedFor(String entryId, String email) =>
      knownAs(email) ??
      sentFor(entryId, email)?.identity ??
      sent
          .where((one) => one.email == email.toLowerCase())
          .lastOrNull
          ?.identity ??
      met._of(email);

  Contacts invitedTo(String email) =>
      copyWith(invited: invited.add(email.toLowerCase()));

  Contacts knowing(String email, Identified identity) => knownAs(email) != null
      ? this
      : copyWith(known: known.add(Known.of(email.toLowerCase(), identity)));

  Contacts meeting(Iterable<Shown> all) => all.fold<Contacts>(
    this,
    (held, one) => held.rememberedFor("", one.email) != null
        ? held
        : held.copyWith(
            met: held.met.add(Known.of(one.email.toLowerCase(), one.identity)),
          ),
  );

  Contacts recognisingAll(Iterable<Shown> all) => all.fold<Contacts>(
    this,
    (held, one) => held.recognising(one.email, one.identity),
  );

  Contacts recognising(String email, Identified moved) => copyWith(
    known: known._recognising(email, moved),
    met: met._recognising(email, moved),
  );

  Contacts forgetting(String email) => copyWith(
    known: known.removeWhere((one) => one.email == email.toLowerCase()),
    sent: sent.removeWhere((one) => one.email == email.toLowerCase()),
    met: met.removeWhere((one) => one.email == email.toLowerCase()),
  );

  Contacts sending(Sent exchange) => copyWith(
    sent: sent
        .removeWhere((one) => one.isFor(exchange.entryId, exchange.email))
        .add(exchange),
  );

  Contacts taking(Taken exchange) =>
      takenFor(exchange.entryId, exchange.commitment) != null
      ? this
      : copyWith(taken: taken.add(exchange));

  IList<Sent> get unanswered =>
      sent.where((one) => knownAs(one.email) == null).toIList();

  IList<String> suggestionsFor(String typed) {
    final needle = typed.trim().toLowerCase();
    return needle.isEmpty
        ? const IListConst<String>([])
        : invited.where((one) => one.contains(needle)).toIList().sort();
  }
}

@freezed
abstract class ContactsRecord with _$ContactsRecord {
  const factory ContactsRecord({
    required Contacts contacts,
    required int version,
  }) = _ContactsRecord;

  const ContactsRecord._();

  ContactsRecord forgetting(String email) =>
      ContactsRecord(contacts: contacts.forgetting(email), version: version);

  ContactsRecord next(Contacts changed) =>
      ContactsRecord(contacts: changed, version: version + 1);
}

extension on IList<Known> {
  Identified? _of(String email) =>
      where((one) => one.email == email.toLowerCase()).firstOrNull?.identity;

  IList<Known> _recognising(String email, Identified moved) => map(
    (one) =>
        one.email == email.toLowerCase() &&
            one.identity.isFormer &&
            !moved.isFormer &&
            one.identity.admits(moved)
        ? Known.of(one.email, moved)
        : one,
  ).toIList();
}
