import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/choices.dart";
import "package:ownsecret/entries/model/image_place.dart";
import "package:ownsecret/entries/model/image_taker.dart";
import "package:ownsecret/entries/store/images.dart";

extension ImageAsking on ImagePlace {
  Future<void> askedFrom(BuildContext context) async {
    final scope = Caffeine.of(context);
    final origin = await PictureOrigin.askedFrom(context);
    if (origin != null) {
      imageAsked(scope, (origin: origin, place: this));
    }
  }
}

extension PictureOrigin on ImageOrigin {
  static Future<ImageOrigin?> askedFrom(BuildContext context) async =>
      Caffeine.of(context).read(imageTaker).hasCamera
      ? await Choices.ask<ImageOrigin>(
          context,
          title: "Where from?",
          offered: const [
            (
              value: ImageOrigin.camera,
              icon: Icons.photo_camera_outlined,
              name: "Camera",
              under: null,
              isOffered: true,
            ),
            (
              value: ImageOrigin.file,
              icon: Icons.folder_open_outlined,
              name: "File",
              under: null,
              isOffered: true,
            ),
          ],
        )
      : ImageOrigin.file;
}
