import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:molt/molt.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/update/store/updates_device.dart";

class UpdateNotice extends StatelessWidget {
  const UpdateNotice({super.key});

  @override
  Widget build(BuildContext context) => context.state(updatesOffered)
      ? const _Standing()
      : const SizedBox.shrink();
}

class _Standing extends StatelessWidget {
  const _Standing();

  @override
  Widget build(BuildContext context) {
    final wasAsked = context.state(updateAsked);
    return switch (context.state(update)) {
      Available(:final release) => Notice(
        message: "Version ${release.version} is ready. Touch to install it.",
        onTap: () {
          final scope = Caffeine.of(context);
          updateTapped(scope);
          updateWanted(scope);
        },
      ),
      Fetching(:final progress) => Notice(
        message: "Fetching the new version, ${(progress * 100).round()} %",
      ),
      Installing() => const Notice(message: "Installing the new version."),
      Failed(:final error) when wasAsked => Notice(
        message:
            "The new version was not installed. It is looked for again within "
            "half an hour.\n$error",
        tone: NoticeTone.wrong,
      ),
      Failed() || Current() => const SizedBox.shrink(),
    };
  }
}
