import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/entries/model/image_taking.dart";
import "package:ownsecret/entries/store/images.dart";

class ImageRefusal extends StatelessWidget {
  const ImageRefusal({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return switch (context.state(imageTaking)) {
      ImageRefused(:final reason) => Notice(
        message: reason,
        tone: NoticeTone.wrong,
        onForgotten: () => imageForgotten(scope),
      ),
      ImageIdle() => const SizedBox.shrink(),
    };
  }
}
