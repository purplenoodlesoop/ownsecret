import "dart:convert";

import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/join_reached.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/devices/model/approvals.dart";
import "package:ownsecret/devices/store/approvals.dart";
import "package:ownsecret/lattice/model/lattice_library.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/store/joining.dart";
import "package:ownsecret/signin/store/sign_in.dart";

import "harness.dart";
import "holder_steps.dart";
import "steps.dart";

extension JoinSteps on Scope {
  Future<JoiningWaiting> askToJoin(String email) {
    signInServerTyped(this, Harness.server.text);
    signInEmailTyped(this, email);
    signInJoinAsked(this);
    return until<Joining, JoiningWaiting>(joining);
  }

  Future<Approvals> reaching() => until<Approvals, Approvals>(
    approvals,
    where: (held) => held.waiting.isNotEmpty,
  );

  Future<JoinReached> reachedOn() async {
    final waiting = await until<Joining, JoiningWaiting>(
      joining,
      where: (held) => held.reached != null,
    );
    return waiting.reached ?? (throw StateError("no digits on the wait"));
  }
}

extension ServerSealing on Approvals {
  Future<List<int>> mintedElsewhere() async {
    const keys = Cipher(LatticeLibrary());
    final sealed = await keys.sealAcrossJoin(
      sealingKey: Bytes.of(waiting.single.request.device.publicKey),
      reached: JoinReached(
        transcript: Bytes.of(utf8.encode("a transcript of the server's own")),
        answer: Bytes.of(waiting.single.request.joinAnswer),
        agreed: Bytes.of([...keys.mintKey().value, ...keys.mintKey().value]),
        code: "",
      ),
      secret: (await MaterialSteps.underAnotherIdentity(
        count: KeyMaterial.firstCount,
      )).encoded,
    );
    return sealed.value;
  }
}
