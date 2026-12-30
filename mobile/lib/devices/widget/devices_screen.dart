import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/devices/model/cut_off.dart";
import "package:ownsecret/devices/model/devices.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/devices/widget/leaving_controls.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/phrase/model/recovery_phrase.dart";
import "package:ownsecret/phrase/widget/words_field.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/session/widget/unsaid.dart";

@RoutePage()
class DevicesScreen extends StatelessWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context) => switch (context.state(cutOff)) {
    CutOffAsking(:final name, :final words, :final error) => _Words(
      name: name,
      words: words,
      error: error,
    ),
    CutOffWorking() => CardPage(
      title: "Your devices",
      children: const [Working()],
    ),
    CutOffNone() => CardPage(
      title: "Your devices",
      dock: [
        RoundButton.close(onPressed: () => Navigator.of(context).maybePop()),
        const SignOut(),
      ],
      children: [
        ...switch (context.state(devices)) {
          DevicesUnread() => const [Working.reaching()],
          DevicesFailed(:final reason) => [
            const _Away(),
            Unsaid(reason),
            QuietButton(
              onPressed: () => devicesRead(Caffeine.of(context)),
              label: "Try again",
            ),
          ],
          DevicesListed(:final devices, :final currentDeviceId) => [
            const _Away(),
            for (final device in devices)
              _Row(device: device, itself: device.deviceId == currentDeviceId),
          ],
        },
        const LeavingControls(),
      ],
    ),
  };
}

class _Away extends StatelessWidget {
  const _Away();

  @override
  Widget build(BuildContext context) => switch (context.state(accountChanges)) {
    ChangesBlocked(:final reason) => Reason(reason),
    ChangesAllowed() => const SizedBox.shrink(),
  };
}

class _Row extends StatelessWidget {
  const _Row({required this.device, required this.itself});

  final Device device;
  final bool itself;

  Future<void> _askFor(BuildContext context) async {
    final scope = Caffeine.of(context);
    final went = await Confirm.ask(
      context,
      title: "Cut off ${device.name}?",
      question:
          "It shows no entries once it next reaches the server, and gets "
          "back in only by an approval or by the recovery phrase. This does "
          "not take back anything it has already read.",
      act: "Cut off",
    );
    if (went) {
      cutOffAsked(scope, (deviceId: device.deviceId, name: device.name));
    }
  }

  @override
  Widget build(BuildContext context) {
    final changes = context.state(accountChanges);
    return WideCard(
      icon: Icons.devices_rounded,
      name: device.name,
      under: itself
          ? "This device"
          : device.carriedKey.isFormerKey
          ? "Its version of OwnSecret has to be updated"
          : null,
      trailing: [
        if (!itself)
          SoftButton(
            tooltip: "Cut off",
            icon: Icons.link_off,
            onPressed: changes is ChangesAllowed
                ? () => unawaited(_askFor(context))
                : null,
          ),
      ],
    );
  }
}

class _Words extends StatelessWidget {
  const _Words({required this.name, required this.words, this.error});

  final String name;
  final String words;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return CardPage(
      title: "Cut off $name",
      dock: [
        RoundButton(
          onPressed: () => cutOffDropped(scope),
          icon: Icons.close_rounded,
          tooltip: "Leave it",
        ),
        PillButton(
          onPressed: PhraseResult.isPhrase(words)
              ? () => cutOffSubmitted(scope)
              : null,
          label: "Cut off",
          weight: Weight.leading,
        ),
      ],
      children: [
        Remark(
          "Cutting $name off seals this account afresh, which takes the "
          "recovery phrase. Nothing is sent until the words are this "
          "account's own.",
        ),
        WordsField(
          initial: words.split(" ").lock,
          onGiven: (given) => cutOffWordsTyped(scope, given.join(" ")),
          outcome: switch (error) {
            null => null,
            final String said => Reason(said),
          },
        ),
      ],
    );
  }
}
