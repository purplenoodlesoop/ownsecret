import "package:flutter/material.dart";
import "package:ownsecret/devices/widget/approval_overlay.dart";
import "package:ownsecret/renewal/widget/renewal_overlay.dart";
import "package:ownsecret/unlock/widget/unlock_gate.dart";

class AppFrame extends StatelessWidget {
  const AppFrame({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => UnlockGate(
    child: ApprovalOverlay(child: RenewalOverlay(child: child)),
  );
}
