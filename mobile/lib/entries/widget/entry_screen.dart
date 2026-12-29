import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/editors.dart";
import "package:ownsecret/entries/store/images.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/reveal.dart";
import "package:ownsecret/entries/widget/entry_actions.dart";
import "package:ownsecret/entries/widget/field_rows.dart";
import "package:ownsecret/entries/widget/image_field.dart";
import "package:ownsecret/entries/widget/notices.dart";

@RoutePage()
class EntryScreen extends StatelessWidget {
  const EntryScreen({
    super.key,
    @PathParam("entryId") required this.entryId,
    @QueryParam("shared") this.shared = false,
  });

  final String entryId;

  final bool shared;

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (ctx) => Caffeine.of(ctx).fork(
      overrides: <StoreOverride>{
        draft,
        revealedField,
        valueEditors,
        draftNamed,
        draftKeyed,
        draftValued,
        draftGenerated,
        draftGrew,
        draftGrewWebsite,
        draftImaged,
        draftShrank,
        fieldFocused,
        imageAsked,
        imageForgotten,
        imageTaking,
        imageTapped,
        revealedImages,
        openEntryId.overrideWith(Store<String>.accum((_) => entryId)),
        openEntryShared.overrideWith(Store<bool>.accum((_) => shared)),
      },
    ),
    child: const _Open(),
  );
}

class _Open extends StatelessWidget {
  const _Open();

  @override
  Widget build(BuildContext context) {
    final edited = context.state(draft);
    final shared = context.state(openEntryShared);
    return PopScope(
      canPop: !edited.changed,
      onPopInvokedWithResult: (popped, _) async {
        if (popped) {
          return;
        }
        final leaving = await Confirm.ask(
          context,
          title: "Leave without saving?",
          question: "The changes to this entry are lost.",
          act: "Leave",
        );
        if (leaving && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            edited.name.trim().isEmpty ? VaultEntry.unnamed : edited.name,
          ),
          actions: shared
              ? [const DropEntry()]
              : const [ShareEntry(), DeleteEntry(), SaveEntry()],
        ),
        body: const Column(
          children: [
            ChangeNotices(),
            ImageRefusal(),
            Expanded(child: FieldRows()),
          ],
        ),
      ),
    );
  }
}
