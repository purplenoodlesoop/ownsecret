import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/code_card.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/app/widget/sheet.dart";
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
      child: Material(
        color: Colors.black54,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: Space.column.size),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Appearance.of(context).ground,
                borderRadius: BorderRadius.vertical(top: Rounding.head.corner),
              ),
              child: Sheet(
                title:
                    "${asking.request.device.name} is asking to join this "
                    "account.",
                actions: [
                  PillButton(
                    onPressed: () =>
                        joinAnswered(scope, JoinAnswer.refused(asking.request)),
                    label: "Turn it away",
                  ),
                  PillButton(
                    onPressed: () => joinAnswered(
                      scope,
                      JoinAnswer.approved(asking.request),
                    ),
                    label: "Let it in",
                    weight: Weight.leading,
                  ),
                ],
                children: [
                  const SheetText("It should be showing this code:"),
                  CodeCard(asking.code),
                  if (error case final String said) Reason(said),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
