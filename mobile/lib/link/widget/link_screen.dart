import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/editors.dart";
import "package:ownsecret/entries/store/images.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/reveal.dart";
import "package:ownsecret/entries/widget/entry_cards.dart";
import "package:ownsecret/link/model/link_page.dart";
import "package:ownsecret/link/store/link_page.dart";

class LinkScreen extends StatelessWidget {
  const LinkScreen({super.key});

  @override
  Widget build(BuildContext context) => switch (context.state(linkPage)) {
    LinkPageOpened(:final content) => KeyedSubtree(
      key: ValueKey(content),
      child: _Opened(content: content),
    ),
    LinkPageOpening() => const _Plain(child: Working()),
    LinkPageNothing() => const _Plain(child: Remark(LinkPage.opensNothing)),
    LinkPageFailed(:final reason) => CardPage(
      title: _Plain.name,
      dock: [
        PillButton(
          onPressed: () => linkPageAsked(Caffeine.of(context)),
          label: "Try again",
          weight: Weight.leading,
        ),
      ],
      children: [Reason(reason)],
    ),
  };
}

class _Plain extends StatelessWidget {
  const _Plain({required this.child});

  static const name = "OwnSecret";

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      CardPage(title: name, children: [child]);
}

class _Opened extends StatelessWidget {
  const _Opened({required this.content});

  final EntryContent content;

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (ctx) => Caffeine.of(ctx).fork(
      overrides: <StoreOverride>{
        valueEditors,
        revealedField,
        revealedImages,
        fieldFocused,
        imageTapped,
        draft.overrideWith(
          Store<EntryDraft>.accum((_) => EntryDraft.of(content)),
        ),
        openEntryShared.overrideWith(Store<bool>.accum((_) => true)),
      },
    ),
    child: const CardPage.slivers(
      slivers: [
        SliverToBoxAdapter(child: EntryCards(under: EntryCards.byHand)),
      ],
    ),
  );
}
