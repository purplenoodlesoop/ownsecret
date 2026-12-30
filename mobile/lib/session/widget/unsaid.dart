import "package:flutter/widgets.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class Unsaid extends StatelessWidget {
  const Unsaid(this.reason, {super.key, this.child});

  final String reason;

  final Widget? child;

  @override
  Widget build(BuildContext context) => switch (context.state(accountChanges)) {
    ChangesBlocked(reason: final said) when said == reason =>
      const SizedBox.shrink(),
    ChangesBlocked() || ChangesAllowed() => child ?? Reason(reason),
  };
}
