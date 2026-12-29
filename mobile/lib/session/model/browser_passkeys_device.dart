import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/session/model/passkeys.dart";

final class BrowserPasskeys implements Passkeys {
  const BrowserPasskeys();

  @override
  Future<Enrolment> enrol({required Bytes salt, required String named}) async =>
      const Enrolment.refused(PasskeyRefusal.none);

  @override
  Future<Bytes?> secret({
    required Bytes credential,
    required Bytes salt,
  }) async => null;
}

final class BrowserShelf implements Shelf {
  const BrowserShelf();

  @override
  Future<String?> read() async => null;

  @override
  Future<void> write(String kept) async {}

  @override
  Future<void> clear() async {}

  @override
  Future<void> persist() async {}
}
