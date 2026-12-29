import "package:flutter/foundation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/session/model/passkeys.dart";

enum PasskeyHolding { gives, declines, gone }

final class FakePasskeys implements Passkeys {
  FakePasskeys(this.cipher, {this.refusal});

  final Cipher cipher;

  final PasskeyRefusal? refusal;

  final ValueNotifier<int> made = ValueNotifier(0);

  final ValueNotifier<int> asked = ValueNotifier(0);

  final ValueNotifier<PasskeyHolding> holding = ValueNotifier(
    PasskeyHolding.gives,
  );

  final ValueNotifier<Map<String, Bytes>> _secrets = ValueNotifier({});

  @override
  Future<Enrolment> enrol({required Bytes salt, required String named}) async {
    if (refusal case final refused?) {
      return Enrolment.refused(refused);
    }
    made.value = made.value + 1;
    final credential = Bytes.of([made.value]);
    _secrets.value = {
      ..._secrets.value,
      credential.toString(): cipher.mintKey(),
    };
    return Enrolment.made(
      credential: credential,
      secret: _secrets.value[credential.toString()]!,
    );
  }

  @override
  Future<Bytes?> secret({
    required Bytes credential,
    required Bytes salt,
  }) async {
    asked.value = asked.value + 1;
    return switch (holding.value) {
      PasskeyHolding.gives => _secrets.value[credential.toString()],
      PasskeyHolding.declines => null,
      PasskeyHolding.gone => cipher.mintKey(),
    };
  }
}

final class MemoryShelf implements Shelf {
  final ValueNotifier<String?> held = ValueNotifier(null);

  @override
  Future<String?> read() async => held.value;

  @override
  Future<void> write(String kept) async {
    held.value = kept;
  }

  @override
  Future<void> clear() async {
    held.value = null;
  }

  @override
  Future<void> persist() async {}
}
