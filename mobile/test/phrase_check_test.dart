import "dart:math";

import "package:caffeine/caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/devices/model/devices.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/phrase/model/recognition.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/store/recognition.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "fake/entries.dart";
import "fake/holder_steps.dart";
import "fake/steps.dart";
import "support_flows_harness.dart";

extension on Scope {
  Future<Answer?> checked(String words) async {
    phraseCheckTyped(this, words);
    await until<Recognition, Recognition>(
      recognition,
      where: (held) => held.words == words,
    );
    final answered = await after<Recognition, Recognition>(
      recognition,
      () => phraseCheckSubmitted(this),
      where: (held) => held.answer != null,
    );
    return answered.answer;
  }
}

void main() {
  test("knows the account's own twelve words", () async {
    final (_, ann) = await HarnessFlows.withAnn();
    expect(await ann.device.scope.checked(ann.phrase.text), Answer.theAccounts);
  });

  test("answers anything else as not the account's", () async {
    final (harness, ann) = await HarnessFlows.withAnn();
    final other = await harness.anAccountNoDeviceOf("bob@example.org");
    expect(await ann.device.scope.checked(other.text), Answer.notTheAccounts);
    expect(
      await ann.device.scope.checked(RecoveryPhrase.mint(Random(77)).text),
      Answer.notTheAccounts,
    );
    expect(
      await ann.device.scope.checked("not a phrase at all"),
      Answer.notTheAccounts,
    );
  });

  test("changes nothing, and calls nothing", () async {
    final (harness, ann) = await HarnessFlows.withAnn();
    final phone = ann.device;
    final entryId = await phone.saved("Mail".named("Key", "one"), 5);
    await phone.scope.until<Devices, DevicesListed>(devices);
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final calls = harness.called.length;
    expect(calls, greaterThan(0));
    final held = phone.scope.read(session);
    final kept = await phone.store.read();
    final sealed = harness.world.entries[("ann@example.org", entryId)]!;
    final was = (
      version: sealed.version,
      content: [...sealed.sealedContent],
      entryKey: [...sealed.sealedEntryKey],
    );
    final account = harness.world.accounts["ann@example.org"]!;
    final standing = [...account.devices.keys];

    await phone.scope.checked(ann.phrase.text);
    await phone.scope.checked(RecoveryPhrase.mint(Random(78)).text);
    await phone.scope.checked("twelve words this is not");
    await Future<void>.delayed(const Duration(milliseconds: 200));

    expect(harness.called.sublist(calls), isEmpty);
    expect(phone.scope.read(session), held);
    expect(await phone.store.read(), kept);
    final now = harness.world.entries[("ann@example.org", entryId)]!;
    expect(now.version, was.version);
    expect(now.sealedContent, was.content);
    expect(now.sealedEntryKey, was.entryKey);
    expect([...account.devices.keys], standing);
    expect(phone.entriesHeld.length, 1);
  });

  test("answers the same with the server out of reach", () async {
    final (harness, ann) = await HarnessFlows.withAnn();
    final again = harness.device(store: ann.device.store, reachable: false);
    await again.scope.until<Session, SessionSignedIn>(session);
    await again.scope.until<Reach, ReachUnreachable>(reach);
    expect(await again.scope.checked(ann.phrase.text), Answer.theAccounts);
    expect(
      await again.scope.checked(RecoveryPhrase.mint(Random(79)).text),
      Answer.notTheAccounts,
    );
  });

  test("keeps no words once it is left", () async {
    final (_, ann) = await HarnessFlows.withAnn();
    final phone = ann.device;
    await phone.scope.checked(ann.phrase.text);
    phraseCheckLeft(phone.scope);
    await phone.scope.until<Recognition, Recognition>(
      recognition,
      where: (held) => held == const Recognition(),
    );
  });
}
