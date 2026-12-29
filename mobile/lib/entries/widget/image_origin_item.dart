import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/entries/model/image_place.dart";
import "package:ownsecret/entries/model/image_taker.dart";
import "package:ownsecret/entries/store/images.dart";

class ImageOriginItem extends StatelessWidget {
  const ImageOriginItem({super.key, required this.origin, required this.place});

  final ImageOrigin origin;

  final ImagePlace place;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return MenuItemButton(
      onPressed: () => imageAsked(scope, (origin: origin, place: place)),
      leadingIcon: Icon(switch (origin) {
        ImageOrigin.camera => Icons.photo_camera_outlined,
        ImageOrigin.file => Icons.folder_open_outlined,
      }),
      child: Text(switch (origin) {
        ImageOrigin.camera => "Camera",
        ImageOrigin.file => "File",
      }),
    );
  }
}
