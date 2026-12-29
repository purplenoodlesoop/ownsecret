import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/entries/model/image_place.dart";
import "package:ownsecret/entries/model/image_taker.dart";
import "package:ownsecret/entries/model/image_taking.dart";
import "package:ownsecret/entries/store/images.dart";
import "package:ownsecret/entries/widget/image_origin_item.dart";

class ImageField extends StatelessWidget {
  const ImageField({
    super.key,
    required this.field,
    required this.image,
    required this.readOnly,
  });

  final int field;

  final Bytes image;

  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final shown = context.state(revealedImages).contains(field);
    return InkWell(
      onTap: () => imageTapped(scope, field),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: "Image",
          border: const OutlineInputBorder(),
          suffixIcon: readOnly ? null : _ReplaceImage(field: field),
        ),
        child: shown
            ? Image.memory(
                image.held,
                width: double.infinity,
                fit: BoxFit.fitWidth,
                gaplessPlayback: true,
                errorBuilder: (_, _, _) =>
                    const Icon(Icons.broken_image_outlined),
              )
            : const Icon(Icons.image_outlined),
      ),
    );
  }
}

class _ReplaceImage extends StatelessWidget {
  const _ReplaceImage({required this.field});

  final int field;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final place = ImagePlace.replacing(field);
    if (!context.state(imageTaker).hasCamera) {
      return IconButton(
        onPressed: () =>
            imageAsked(scope, (origin: ImageOrigin.file, place: place)),
        icon: const Icon(Icons.edit_outlined),
        tooltip: "Edit",
      );
    }
    return MenuAnchor(
      menuChildren: [
        for (final origin in ImageOrigin.values)
          ImageOriginItem(origin: origin, place: place),
      ],
      builder: (_, menu, _) => IconButton(
        onPressed: () => menu.isOpen ? menu.close() : menu.open(),
        icon: const Icon(Icons.edit_outlined),
        tooltip: "Edit",
      ),
    );
  }
}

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
