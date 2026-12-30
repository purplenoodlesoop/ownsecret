import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/entries/model/write.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class ChangeNotices extends StatelessWidget {
  const ChangeNotices({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Column(
      children: [
        if (context.state(accountChanges) case ChangesBlocked(:final reason))
          Notice(message: reason),
        switch (context.state(write)) {
          WriteFailed(:final reason) => Notice(
            message: reason,
            tone: NoticeTone.wrong,
            onForgotten: () => writeForgotten(scope),
          ),
          final WriteListed listed => Notice(
            message: listed.outcome,
            tone: listed.unsaved.isEmpty ? NoticeTone.plain : NoticeTone.wrong,
            onForgotten: () => writeForgotten(scope),
          ),
          WriteIdle() || WriteWorking() => const SizedBox.shrink(),
        },
      ],
    );
  }
}
