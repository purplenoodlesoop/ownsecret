import "dart:convert";

import "package:fixnum/fixnum.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/contacts/model/contacts.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/share.pb.dart" as pb;

extension ContactsSealing on Cipher {
  Future<pb.SealedContacts> sealedContacts({
    required KeyMaterial material,
    required String accountId,
    required ContactsRecord record,
  }) async => pb.SealedContacts(
    version: Int64(record.version),
    sealed: (await wrapWith(
      await contactsKeyOf(material),
      Bytes.of(utf8.encode(jsonEncode(record.contacts.toJson()))),
      boundTo: contactsBinding(
        material,
        accountId: accountId,
        version: record.version,
      ),
    )).value,
  );

  Future<ContactsRecord?> openedContacts({
    required KeyMaterial material,
    required String accountId,
    required pb.GetContactsResponse held,
  }) async {
    final version = held.contacts.version.toInt();
    if (version == 0) {
      return ContactsRecord(
        contacts: Contacts.startingFrom(held.invitedEmails),
        version: 0,
      );
    }
    final opened = await unwrapWith(
      await contactsKeyOf(material),
      Bytes.of(held.contacts.sealed),
      boundTo: contactsBinding(
        material,
        accountId: accountId,
        version: version,
      ),
    );
    if (opened == null) {
      return null;
    }
    try {
      final decoded = jsonDecode(utf8.decode(opened.value));
      return decoded is Map<String, Object?>
          ? ContactsRecord(
              contacts: Contacts.fromJson(decoded),
              version: version,
            )
          : null;
    } on Object catch (_) {
      return null;
    }
  }
}
