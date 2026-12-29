import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/foundation.dart";
import "package:flutter_test/flutter_test.dart";
import "package:grpc/grpc.dart";
import "package:grpc/grpc_connection_interface.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/devices/model/approvals.dart";
import "package:ownsecret/devices/store/approvals.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/store/joining.dart";
import "package:ownsecret/signin/store/sign_in.dart";
import "package:ownsecret/signup/model/sign_up.dart";
import "package:ownsecret/signup/store/sign_up.dart";
import "package:ownsecret/transfer/model/transfer.dart";
import "package:ownsecret/transfer/store/transfer.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/steps.dart";
import "fake/transferring.dart";
import "fake/transport.dart";
import "support_flows_harness.dart";

final class LosingAnswers extends ClientChannelBase {
  LosingAnswers(this._next, this._method, {required int after})
    : _left = ValueNotifier(after);

  final ClientChannelBase _next;

  final String _method;

  final ValueNotifier<int> _left;

  void mend() => _left.value = 1 << 30;

  @override
  ClientCall<Q, R> createCall<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
  ) {
    final call = _next.createCall(method, requests, options);
    if (!method.path.endsWith("/$_method")) {
      return call;
    }
    _left.value = _left.value - 1;
    if (_left.value >= 0) {
      return call;
    }
    call.response.drain<void>().ignore();
    return UnreachableChannel().createCall(
      method,
      Stream<Q>.empty(),
      CallOptions(),
    );
  }

  @override
  ClientConnection createConnection() =>
      throw StateError("Every call goes to the channel behind this one.");
}

void main() {
  test("a device that lost the connection while it waited is let in all the "
      "same", () async {
    final (harness, ann) = await HarnessFlows.withAnn();
    final asking = harness.device(name: "A laptop", seed: 2);
    signInServerTyped(asking.scope, Harness.server.text);
    signInEmailTyped(asking.scope, ann.email);
    signInJoinAsked(asking.scope);
    final asked = await ann.device.scope.until<Approvals, Approvals>(
      approvals,
      where: (held) => held.waiting.isNotEmpty,
    );
    final join = harness.world.byEmail(ann.email)!.joins.values.single;
    join.controller.addError(const GrpcError.unavailable("dropped"));
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(asking.scope.read(joining), isA<JoiningWaiting>());

    joinAnswered(
      ann.device.scope,
      JoinAnswer.approved(asked.waiting.single.request),
    );
    await asking.scope.until<Session, SessionSignedIn>(session);
  });

  test("an account whose making was never answered is gone on with under the "
      "same words", () async {
    final harness = await HarnessFlows.started();
    final losing = LosingAnswers(harness.channel, "CreateAccount", after: 0);
    final device = harness.device(over: losing);
    signUpEmailTyped(device.scope, "ann@example.org");
    signUpServerTyped(device.scope, Harness.server.text);
    signUpSubmitted(device.scope);
    final shown = await device.scope.until<SignUp, SignUpReading>(signUp);
    signUpPhraseKept(device.scope);
    await device.scope.giveTheWordsBack(shown.phrase);
    final waiting = await device.scope.until<SignUp, SignUpConfirming>(
      signUp,
      where: (held) => held.error != null,
    );
    expect(waiting.phrase, shown.phrase);
    losing.mend();
    signUpConfirmed(device.scope);
    await device.scope.until<Session, SessionSignedIn>(session);
    await device.saved("Mail".named(), 3);
  });

  test("an import the connection cut short is finished by importing the file "
      "again", () async {
    final given = await Transferring.start();
    addTearDown(given.harness.stop);
    final Transferring(:harness, :ann, :hersHolding, :hersExported) = given;
    for (final at in Iterable<int>.generate(4)) {
      await hersHolding("Entry $at", 20 + at);
    }
    final losing = LosingAnswers(harness.channel, "CreateEntry", after: 2);
    final his = harness.device(over: losing, name: "Hers", seed: 8);
    await his.scope.signUpWith("cat@example.org");
    his.imports.picked.value = await hersExported();

    Future<Transfer> importing() async {
      await given.settled(his, () => importAsked(his.scope));
      return given.settled(
        his,
        () => importSecretGiven(his.scope, ann.phrase.text),
      );
    }

    final cut = await importing();
    expect((cut as TransferFailed).reason, contains("2 of 4 entries"));
    losing.mend();
    expect(await importing(), isA<TransferDone>());
    await his.untilListed((listed) => listed.length == 4);
    expect(
      his.entriesHeld.map((entry) => entry.content.name).toISet().length,
      4,
    );
    expect(await importing(), isA<TransferFailed>());
  });

  test("a call has longer the more it carries", () {
    const image = 15 * 1024 * 1024;
    expect(OwnSecretClient.within(0), OwnSecretClient.unaryDeadline);
    expect(
      OwnSecretClient.within(image),
      greaterThan(const Duration(minutes: 5)),
    );
    expect(
      OwnSecretClient.within(EntryContent.blank.plain.length),
      lessThan(OwnSecretClient.unaryDeadline + const Duration(seconds: 1)),
    );
  });
}
