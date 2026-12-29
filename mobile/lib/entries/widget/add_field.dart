import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/choices.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/entries/model/image_place.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/widget/image_asking.dart";

class AddField extends StatelessWidget {
  const AddField({super.key});

  @override
  Widget build(BuildContext context) => QuietButton(
    label: "Add field",
    onPressed: () => unawaited(_adding(context)),
  );

  Future<void> _adding(BuildContext context) async {
    final scope = Caffeine.of(context);
    final wanted = await Choices.ask<_Added>(
      context,
      title: "Add field",
      offered: const [
        (
          value: _Added.text,
          icon: Icons.text_fields_rounded,
          name: "Text",
          under: null,
          isOffered: true,
        ),
        (
          value: _Added.website,
          icon: Icons.language_rounded,
          name: "Website",
          under: "Where the entry fills itself in",
          isOffered: true,
        ),
        (
          value: _Added.code,
          icon: Icons.timer_outlined,
          name: "One-time code",
          under: "From a secret or a QR code",
          isOffered: true,
        ),
        (
          value: _Added.image,
          icon: Icons.image_outlined,
          name: "Image",
          under: null,
          isOffered: true,
        ),
      ],
    );
    switch (wanted) {
      case _Added.text:
        draftGrew(scope);
      case _Added.website:
        draftGrewWebsite(scope);
      case _Added.code:
        draftGrewCode(scope);
      case _Added.image when context.mounted:
        await const ImagePlace.added().askedFrom(context);
      case _Added.image || null:
        return;
    }
  }
}

enum _Added { text, website, code, image }
