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
  const Working({super.key, this.said});

  const Working.reaching({super.key}) : said = "Reaching the server…";

  final String? said;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(48),
    child: Column(
      spacing: 20,
      children: [
        const CircularProgressIndicator(),
        if (said case final said?)
          Semantics(
            liveRegion: true,
            child: Text(
              said,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(fontSize: 15),
            ),
          ),
      ],
    ),
  );
}
