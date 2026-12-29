import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/entries/model/image_place.dart";
import "package:ownsecret/entries/store/images.dart";
import "package:ownsecret/entries/widget/image_asking.dart";

class ImageField extends StatelessWidget {
  const ImageField({
    super.key,
    required this.field,
    required this.image,
    this.isReplaceable = false,
  });

  final int field;

  final Bytes image;

  final bool isReplaceable;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final shown = context.state(revealedImages).contains(field);
    final look = Appearance.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Space.between.size,
      children: [
        Expanded(
          child: Semantics(
            button: true,
            label: shown ? "Hide the image" : "Show the image",
            child: InkWell(
              borderRadius: Rounding.tile.all,
              onTap: () => imageTapped(scope, field),
              child: Container(
                constraints: BoxConstraints(minHeight: Space.tile.size),
                alignment: AlignmentDirectional.centerStart,
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: shown
                    ? ClipRRect(
                        borderRadius: Rounding.tile.all,
                        child: Image.memory(
                          image.held,
                          width: double.infinity,
                          fit: BoxFit.fitWidth,
                          gaplessPlayback: true,
                          errorBuilder: (_, _, _) =>
                              const Icon(Icons.broken_image_outlined),
                        ),
                      )
                    : Row(
                        spacing: Space.between.size,
                        children: [
                          Icon(Icons.image_outlined, color: look.ink),
                          Text(
                            "Touch to see it",
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
        if (isReplaceable)
          SoftButton(
            onPressed: () =>
                unawaited(ImagePlace.replacing(field).askedFrom(context)),
            icon: Icons.edit_outlined,
            tooltip: "Edit",
          ),
      ],
    );
  }
}
