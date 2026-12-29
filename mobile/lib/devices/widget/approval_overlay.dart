import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/devices/model/approvals.dart";
import "package:ownsecret/devices/store/approvals.dart";

class ApprovalOverlay extends StatelessWidget {
  const ApprovalOverlay({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final held = context.state(approvals);
    final asking = held.waiting.firstOrNull;
    return Stack(
      children: [
        child,
        if (asking != null) _Asked(asking: asking, error: held.error),
      ],
    );
  }
}

class _Asked extends StatelessWidget {
  const _Asked({required this.asking, this.error});

  final Asking asking;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Positioned.fill(
      child: ColoredBox(
        color: Colors.black54,
        child: Center(
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "${asking.request.device.name} is asking to join this "
                    "account.",
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const Text("It should be showing this code:"),
                  Text(
                    asking.code,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  if (error case final String said) Reason(said),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () => joinAnswered(
                          scope,
                          JoinAnswer.refused(asking.request),
                        ),
                        child: const Text("Turn it away"),
                      ),
                      FilledButton(
                        onPressed: () => joinAnswered(
                          scope,
                          JoinAnswer.approved(asking.request),
                        ),
                        child: const Text("Let it in"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
