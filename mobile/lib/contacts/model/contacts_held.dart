import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/contacts/model/contacts.dart";

part "contacts_held.freezed.dart";

@freezed
sealed class ContactsHeld with _$ContactsHeld {
  const factory ContactsHeld.unknown() = ContactsUnknown;

  const factory ContactsHeld.read(ContactsRecord record) = ContactsRead;

  const factory ContactsHeld.unread(String reason) = ContactsUnread;

  const ContactsHeld._();

  Contacts get contacts => switch (this) {
    ContactsRead(:final record) => record.contacts,
    ContactsUnknown() || ContactsUnread() => Contacts.empty,
  };

  ContactsHeld seen(ContactsRecord record) => switch (this) {
    ContactsRead(record: final held) when held.version > record.version => this,
    ContactsRead() ||
    ContactsUnknown() ||
    ContactsUnread() => ContactsHeld.read(record),
  };
}
