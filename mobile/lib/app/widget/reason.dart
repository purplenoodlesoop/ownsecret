import "package:flutter/material.dart";
import "package:ownsecret/app/widget/notice.dart";

class Reason extends StatelessWidget {
  const Reason(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) =>
      Notice(message: text, tone: NoticeTone.wrong);
}

class Working extends StatelessWidget {
  const Working({super.key});

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(48),
    child: Center(child: CircularProgressIndicator()),
  );
}
