import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/devices/model/cut_off.dart";
import "package:ownsecret/devices/model/devices.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/devices/widget/leaving_controls.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

@RoutePage()
class DevicesScreen extends StatelessWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("Devices")),
    body: switch (context.state(cutOff)) {
      CutOffAsking(:final name, :final words, :final error) => _Words(
        name: name,
        words: words,
        error: error,
      ),
      CutOffWorking() => const Working(),
      CutOffNone() => switch (context.state(devices)) {
        DevicesUnread() => const Working(),
        DevicesFailed(:final reason) => _Unread(reason: reason),
        DevicesListed(:final devices, :final currentDeviceId) => _Listed(
          devices: devices,
          currentDeviceId: currentDeviceId,
        ),
      },
    },
  );
}

class _Unread extends StatelessWidget {
  const _Unread({required this.reason});

  final String reason;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Reason(reason),
      TextButton(
        onPressed: () => devicesRead(Caffeine.of(context)),
        child: const Text("Try again"),
      ),
      const Divider(),
      const LeavingControls(),
    ],
  );
}

class _Listed extends StatelessWidget {
  const _Listed({required this.devices, required this.currentDeviceId});

  final IList<Device> devices;
  final String currentDeviceId;

  @override
  Widget build(BuildContext context) => ListView(
    children: [
      ...devices.map(
        (device) =>
            _Row(device: device, itself: device.deviceId == currentDeviceId),
      ),
      const Divider(),
      const LeavingControls(),
    ],
  );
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
    return ListTile(
      title: Text(device.name),
      subtitle: itself
          ? const Text("This device")
          : device.carriedKey.isFormerKey
          ? const Text("Its version of OwnSecret has to be updated")
          : null,
      trailing: itself
          ? null
          : IconButton(
              tooltip: "Cut off",
              icon: const Icon(Icons.link_off),
              onPressed: changes is ChangesAllowed
                  ? () => unawaited(_askFor(context))
                  : null,
            ),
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
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          "Cutting $name off seals this account afresh, which takes the "
          "recovery phrase. Nothing is sent until the words are this "
          "account's own.",
        ),
        TypedField(
          label: "The twelve words",
          initial: words,
          onTyped: (text) => cutOffWordsTyped(scope, text),
        ),
        if (error case final String said) Reason(said),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () => cutOffSubmitted(scope),
          child: Text("Cut off $name"),
        ),
        TextButton(
          onPressed: () => cutOffDropped(scope),
          child: const Text("Leave it"),
        ),
      ],
    );
  }
}
