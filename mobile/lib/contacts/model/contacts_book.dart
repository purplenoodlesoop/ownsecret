import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/contacts/model/contacts.dart";
import "package:ownsecret/contacts/model/contacts_sealing.dart";
import "package:ownsecret/contacts/model/refusal.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;

final class ContactsBook {
  const ContactsBook({
    required this.vault,
    required this.keys,
    required this.material,
    required this.accountId,
  });

  static const attempts = 4;

  final Vault vault;

  final Cipher keys;

  final KeyMaterial material;

  final String accountId;

  Future<ContactsRecord> fetch() async =>
      await keys.openedContacts(
        material: material,
        accountId: accountId,
        held: await vault.contacts(),
      ) ??
      (throw const ShareRefusal.contactsUnopenable());

  Future<pb.SealedContacts> sealed(ContactsRecord record) => keys
      .sealedContacts(material: material, accountId: accountId, record: record);

  Future<ContactsRecord> change(Contacts Function(Contacts held) apply) =>
      settled((fresh) async {
        final changed = apply(fresh.contacts);
        if (changed == fresh.contacts) {
          return fresh;
        }
        final written = fresh.next(changed);
        await vault.writeContacts(await sealed(written));
        return written;
      });

  Future<T> settled<T>(Future<T> Function(ContactsRecord fresh) attempt) =>
      _settling(attempt, attempts);

  Future<T> _settling<T>(
    Future<T> Function(ContactsRecord fresh) attempt,
    int left,
  ) async {
    final fresh = await fetch();
    try {
      return await attempt(fresh);
    } on VaultFailure catch (failure) {
      if (failure.problem != VaultProblem.stale || left <= 1) {
        rethrow;
      }
      return _settling(attempt, left - 1);
    }
  }
}
