import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/entries/model/image_place.dart";
import "package:ownsecret/entries/model/image_taker.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/images.dart";
import "package:ownsecret/entries/widget/image_origin_item.dart";

class AddField extends StatelessWidget {
  const AddField({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final hasCamera = context.state(imageTaker).hasCamera;
    return Align(
      alignment: Alignment.centerLeft,
      child: MenuAnchor(
        menuChildren: [
          MenuItemButton(
            onPressed: () => draftGrew(scope),
            leadingIcon: const Icon(Icons.text_fields),
            child: const Text("Text"),
          ),
          MenuItemButton(
            onPressed: () => draftGrewWebsite(scope),
            leadingIcon: const Icon(Icons.language),
            child: const Text("Website"),
          ),
          if (hasCamera)
            SubmenuButton(
              leadingIcon: const Icon(Icons.image_outlined),
              menuChildren: [
                for (final origin in ImageOrigin.values)
                  ImageOriginItem(
                    origin: origin,
                    place: const ImagePlace.added(),
                  ),
              ],
              child: const Text("Image"),
            )
          else
            MenuItemButton(
              onPressed: () => imageAsked(scope, (
                origin: ImageOrigin.file,
                place: const ImagePlace.added(),
              )),
              leadingIcon: const Icon(Icons.image_outlined),
              child: const Text("Image"),
            ),
        ],
        builder: (_, menu, _) => TextButton.icon(
          onPressed: () => menu.isOpen ? menu.close() : menu.open(),
          icon: const Icon(Icons.add),
          label: const Text("Add field"),
        ),
      ),
    );
  }
}
