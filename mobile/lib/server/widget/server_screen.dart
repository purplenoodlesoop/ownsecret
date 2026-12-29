import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/address/store/served_from.dart";
import "package:ownsecret/address/widget/server_field.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/server/model/moving.dart";
import "package:ownsecret/server/store/moving.dart";

@RoutePage()
class ServerScreen extends StatelessWidget {
  const ServerScreen({super.key});

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (ctx) =>
        Caffeine.of(ctx).fork(overrides: <StoreOverride>{moving}),
    child: Scaffold(
      appBar: AppBar(title: const Text("Server address")),
      body: const _Addresses(),
    ),
  );
}

class _Addresses extends StatelessWidget {
  const _Addresses();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return switch (context.state(moving)) {
      MovingWorking() => const Working(),
      MovingTyping(:final server, :final links, :final error, :final moved) =>
        ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              context.state(servedFrom).isEmpty
                  ? "Where this device reaches the account's server. It is "
                        "asked for this account before anything changes."
                  : "The web version talks to the server it was opened from: "
                        "${context.state(servedFrom)}. At another address, "
                        "open it there.",
            ),
            ServerField(
              initial: server,
              onTyped: (text) => movingServerTyped(scope, text),
            ),
            const SizedBox(height: 16),
            const Text(
              "Links open at the server address. If other people cannot reach "
              "it, give the address they can: links already made are copied "
              "with it too.",
            ),
            TypedField(
              label: "Address for links, if another",
              initial: links,
              hint: "https://example.org",
              onTyped: (text) => movingLinksTyped(scope, text),
            ),
            if (error case final String said) Reason(said),
            if (moved)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text("Changed."),
              ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: () => movingSubmitted(scope),
              child: const Text("Change"),
            ),
          ],
        ),
    };
  }
}
