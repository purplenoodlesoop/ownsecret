import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/entries/model/kind.dart";
import "package:ownsecret/entries/store/changing.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/editors.dart";
import "package:ownsecret/entries/store/images.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/reveal.dart";
import "package:ownsecret/entries/widget/changing_page.dart";
import "package:ownsecret/entries/widget/reading_page.dart";
import "package:ownsecret/update/widget/keeps_from_updates.dart";

@RoutePage()
class EntryScreen extends StatelessWidget {
  const EntryScreen({
    super.key,
    @PathParam("entryId") required this.entryId,
    @QueryParam("shared") this.shared = false,
    @QueryParam("kind") this.kind,
  });

  final String entryId;

  final bool shared;

  final String? kind;

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (ctx) => Caffeine.of(ctx).fork(
      overrides: <StoreOverride>{
        ...changingStores,
        draft,
        revealedField,
        valueEditors,
        draftNamed,
        draftKeyed,
        draftValued,
        draftGenerated,
        draftGrew,
        draftGrewWebsite,
        draftGrewCode,
        codePictured,
        draftImaged,
        draftShrank,
        draftMadeAnew,
        fieldFocused,
        imageAsked,
        imageForgotten,
        imageTaking,
        imageTapped,
        revealedImages,
        openEntryId.overrideWith(Store<String>.accum((_) => entryId)),
        openEntryShared.overrideWith(Store<bool>.accum((_) => shared)),
        openEntryKind.overrideWith(
          Store<EntryKind>.accum((_) => EntryKind.of(kind)),
        ),
      },
    ),
    child: const _Open(),
  );
}

class _Open extends StatelessWidget {
  const _Open();

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !context.state(draft).changed,
    onPopInvokedWithResult: (popped, _) {
      if (!popped) {
        unawaited(_leaving(context));
      }
    },
    child: context.state(changing)
        ? const KeepsFromUpdates(child: ChangingPage())
        : const ReadingPage(),
  );

  Future<void> _leaving(BuildContext context) async {
    final leaving = await Confirm.ask(
      context,
      title: "Leave without saving?",
      question: "The changes to this entry are lost.",
      act: "Leave",
    );
    if (leaving && context.mounted) {
      Navigator.of(context).pop();
    }
  }
}
