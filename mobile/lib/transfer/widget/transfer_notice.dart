import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/transfer/model/transfer.dart";
import "package:ownsecret/transfer/store/transfer.dart";

class TransferNotice extends StatelessWidget {
  const TransferNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return switch (context.state(transfer)) {
      TransferDone(:final outcome) => Notice(
        message: outcome,
        onForgotten: () => transferForgotten(scope),
      ),
      TransferFailed(:final reason) => Notice(
        message: reason,
        tone: NoticeTone.wrong,
        onForgotten: () => transferForgotten(scope),
      ),
      TransferIdle() ||
      TransferWorking() ||
      TransferNeeding() => const SizedBox.shrink(),
    };
  }
}
