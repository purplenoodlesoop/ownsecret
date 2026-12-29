import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/phrase/model/recognition.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/store/recognition.dart";
import "package:ownsecret/renewal/model/renewal_ask.dart";
import "package:ownsecret/renewal/store/renewal_ask.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/harness.dart";
import "fake/steps.dart";
import "fake/transport.dart";
import "support_flows_harness.dart";
import "support_move.dart";

extension on Scope {
  Future<void> reopened() async {
    await until<RenewalAsk, RenewalAsk>(
      renewalAsk,
      where: (held) => held is! RenewalDue,
    );
    await after<RenewalAsk, RenewalDue>(renewalAsk, () => lockAsked(this));
  }
}

void main() {
  test("an account of the present form is never asked", () async {
    final (_, ann) = await HarnessFlows.withAnn();
    await ann.device.scope.until<RenewalAsk, RenewalHeld>(renewalAsk);
    await ann.device.scope.reopened();
    await ann.device.scope.until<RenewalAsk, RenewalHeld>(renewalAsk);
  });

  test("one from before is asked at each unlocked open until it gives its "
      "words, and not between", () async {
    final family = await Family.made();
    final first = family.first.started();
    final Device(:scope) = first;
    await scope.until<RenewalAsk, RenewalAsking>(renewalAsk);
    renewalPutAside(scope);
    await scope.until<RenewalAsk, RenewalPutAside>(renewalAsk);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(scope.read(renewalAsk), const RenewalAsk.putAside());
    await scope.reopened();
    expect(await first.moves(family.ann), const RenewalAsk.held());
    await scope.reopened();
    await scope.until<RenewalAsk, RenewalHeld>(renewalAsk);
  });

  test("any other words move nothing, and neither does the phrase "
      "check", () async {
    final family = await Family.made();
    final first = family.first.started();
    final Device(:scope) = first;
    final other = RecoveryPhrase.mint(Random(91)).text;
    await first.givesWords(other);
    await scope.until<RenewalAsk, RenewalAsking>(
      renewalAsk,
      where: (held) => held.error == Answer.notTheAccounts.said,
    );
    phraseCheckTyped(scope, family.ann.phrase.text);
    phraseCheckSubmitted(scope);
    await scope.until<Recognition, Recognition>(
      recognition,
      where: (held) => held.answer == Answer.theAccounts,
    );
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(family.ann.held.hasMoved, isFalse);
    expect(scope.read(renewalAsk), isA<RenewalAsking>());
  });

  test("with the server out of reach the ask waits, and comes once it is "
      "there again", () async {
    final family = await Family.made();
    final line = SwitchedChannel(family.harness.channel);
    final away = family.first.started(over: line);
    await away.scope.until<Reach, ReachUnreachable>(reach);
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(away.scope.read(renewalAsk), const RenewalAsk.due());
    line.up();
    away.resumes.resume();
    await away.scope.until<RenewalAsk, RenewalAsking>(renewalAsk);
    await away.dispose();
  });
}
