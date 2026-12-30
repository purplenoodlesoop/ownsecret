import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";
import "package:ownsecret/unlock/store/unlock.dart";

import "fake/credential.dart";
import "fake/device_store.dart";
import "fake/harness.dart";
import "fake/signing_up.dart";
import "fake/steps.dart";
import "fake/transport.dart";
import "support_flows_harness.dart";

const _making = "CreateAccount";

const _tooOften = GrpcError.resourceExhausted("Asked for too often.");

void main() {
  test("a server that was asked too often makes the account of the same words "
      "when it is asked again", () async {
    final harness = await HarnessFlows.started();
    final Device(:scope) = harness.device();
    harness.faults.refusing[_making] = _tooOften;
    final phrase = await scope.wordsGiven();
    expect((await scope.setBack(phrase)).told, contains("too often"));

    harness.faults.refusing.clear();
    signUpConfirmed(scope);
    await scope.signedIn();
    await harness.device(name: "Another", seed: 2).scope.broughtBackBy(phrase);
  });

  test("a failure nobody foresaw keeps the words", () async {
    final harness = await HarnessFlows.started();
    final raising = RaisingChannel(harness.channel)..raising.add(_making);
    final Device(:scope) = harness.device(over: raising);
    final phrase = await scope.wordsGiven();
    await scope.setBack(phrase);
    signUpConfirmed(scope);
    await scope.signedIn();
  });

  test("a server that comes back makes the account unasked", () async {
    final harness = await HarnessFlows.started();
    final Device(:scope, :network) = harness.device();
    harness.faults.unheard.add(_making);
    final phrase = await scope.wordsGiven();
    await scope.setBack(phrase);
    expect(harness.world.accounts, isEmpty);

    harness.faults.unheard.clear();
    network.change();
    await scope.signedIn();
  });

  test("an account whose answer was lost is this person's own, also when the "
      "server then refuses", () async {
    final harness = await HarnessFlows.started();
    final Device(:scope) = harness.device();
    harness.faults.unanswered.add(_making);
    final phrase = await scope.wordsGiven();
    await scope.setBack(phrase);
    expect(harness.world.accounts.keys, ["ann@example.org"]);

    harness.faults.unanswered.clear();
    harness.faults.refusing[_making] = _tooOften;
    signUpConfirmed(scope);
    await scope.until<SignUp, SignUpConfirming>(
      signUp,
      where: (held) => held.told?.contains("too often") ?? false,
    );
    harness.faults.refusing.clear();
    signUpConfirmed(scope);
    await scope.signedIn();
    expect(harness.world.accounts.values.single.devices.length, 1);
  });

  test("an account whose answer was lost is found again after the phrase was "
      "read once more", () async {
    final harness = await HarnessFlows.started();
    final Device(:scope) = harness.device();
    harness.faults.unanswered.add(_making);
    final phrase = await scope.wordsGiven();
    await scope.setBack(phrase);
    signUpWentBack(scope);
    await scope.until<SignUp, SignUpReading>(signUp);
    harness.faults.unanswered.clear();
    signUpPhraseKept(scope);
    await scope.giveTheWordsBack(phrase);
    await scope.signedIn();
    expect(harness.world.accounts.values.single.devices.length, 1);
  });

  for (final isMade in const [true, false]) {
    final how = isMade ? "had made the account" : "had never heard";
    test("an app that ended before the answer goes on when it is opened, where "
        "the server $how", () async {
      final harness = await HarnessFlows.started();
      final store = MemoryDeviceStore();
      final ended = harness.device(store: store);
      final lost = isMade ? harness.faults.unanswered : harness.faults.unheard
        ..add(_making);
      final phrase = await ended.scope.wordsGiven();
      await ended.scope.setBack(phrase);
      await ended.dispose();
      expect(harness.world.accounts.length, isMade ? 1 : 0);

      lost.clear();
      final opened = harness.device(store: store, seed: 2);
      await opened.scope.signedIn();
      expect(harness.world.accounts.values.single.devices.length, 1);
      await harness
          .device(name: "Another", seed: 3)
          .scope
          .broughtBackBy(phrase);
    });
  }

  test("an answer that comes while the app is locked lets nobody in before "
      "the credential", () async {
    final harness = await HarnessFlows.started();
    final credential = AskedCredential();
    final Device(:scope) = harness.device(credential: credential);
    await Harness.waitUntil(() => credential.waiting > 0, "never asked");
    credential.answer(given: true);
    await scope.until<Session, SessionSignedOut>(session);
    final answering = Completer<void>();
    harness.faults.slow[_making] = answering.future;
    await scope.wordsGiven();
    await Harness.waitUntil(
      () => harness.world.accounts.isNotEmpty,
      "the server never heard of it",
    );

    lockAsked(scope);
    await Harness.waitUntil(() => credential.waiting > 0, "never asked again");
    expect(scope.read(signUp), isA<SignUpAsking>());
    answering.complete();
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(scope.read(session), const Session.unread());

    credential.answer(given: true);
    await scope.signedIn();
  });

  test("a locked app holds nothing of a sign-up that waits, and goes on once "
      "it is open", () async {
    final harness = await HarnessFlows.started();
    final credential = AskedCredential();
    final Device(:scope) = harness.device(credential: credential);
    await Harness.waitUntil(() => credential.waiting > 0, "never asked");
    credential.answer(given: true);
    await scope.until<Session, SessionSignedOut>(session);
    harness.faults.unheard.add(_making);
    final phrase = await scope.wordsGiven();
    await scope.setBack(phrase);

    lockAsked(scope);
    await Harness.waitUntil(() => credential.waiting > 0, "never asked again");
    expect(scope.read(signUp), isA<SignUpAsking>());
    expect(scope.read(session), const Session.unread());
    harness.faults.unheard.clear();
    credential.answer(given: true);
    await scope.signedIn();
  });

  test("words that were given up are kept nowhere, and a late answer signs "
      "nobody in", () async {
    final harness = await HarnessFlows.started();
    final store = MemoryDeviceStore();
    final Device(:scope) = harness.device(store: store);
    final answering = Completer<void>();
    harness.faults.slow[_making] = answering.future;
    await scope.wordsGiven();
    await Harness.waitUntil(
      () => harness.world.accounts.isNotEmpty,
      "the server never heard of it",
    );

    signUpGivenUp(scope);
    final form = await scope.until<SignUp, SignUpAsking>(signUp);
    expect(form.email, "ann@example.org");
    await Harness.waitUntil(() => store.isEmpty, "something is still kept");
    answering.complete();
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(scope.read(session), const Session.signedOut());
    expect(store.isEmpty, isTrue);
  });

  test("an address taken meanwhile is said over the words, which nothing then "
      "keeps", () async {
    final harness = await HarnessFlows.started();
    final store = MemoryDeviceStore();
    final Device(:scope) = harness.device(store: store);
    final phrase = await scope.wordsShown();
    signUpPhraseKept(scope);
    await harness
        .device(name: "Quicker", seed: 2)
        .scope
        .signUpWith("ann@example.org");
    await scope.giveTheWordsBack(phrase);
    final met = await scope.setBack(phrase);
    expect(met.told, contains("does not take that address"));
    expect(scope.read(session), const Session.signedOut());
    await Harness.waitUntil(() => store.isEmpty, "something is still kept");
  });
}
