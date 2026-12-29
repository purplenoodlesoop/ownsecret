import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/fill/store/filling.dart";

class WaitingNotice extends StatelessWidget {
  const WaitingNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final waiting = context.state(filling).waiting;
    return waiting == 0
        ? const SizedBox.shrink()
        : Notice(
            message:
                "${waiting.counted("password", "passwords")} saved from "
                "sign-in forms, not added yet",
            onTap: () => unawaited(context.router.push(const FillingRoute())),
          );
  }
}
