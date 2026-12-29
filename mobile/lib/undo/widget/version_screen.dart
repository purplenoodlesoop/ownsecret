import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/images.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/reveal.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/entries/widget/entry_cards.dart";
import "package:ownsecret/entries/widget/notices.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/undo/model/undo.dart";
import "package:ownsecret/undo/store/open_version.dart";
import "package:ownsecret/undo/widget/written_at.dart";

@RoutePage()
class VersionScreen extends StatelessWidget {
  const VersionScreen({
    super.key,
    @PathParam("entryId") required this.entryId,
    @PathParam("version") required this.version,
    @QueryParam("deleted") this.deleted = false,
  });

  final String entryId;

  final int version;

  final bool deleted;

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (ctx) => Caffeine.of(ctx).fork(
      overrides: <StoreOverride>{
        openVersion,
        openVersionAsked,
        openEntryId.overrideWith(Store<String>.accum((_) => entryId)),
        openVersionNumber.overrideWith(Store<int>.accum((_) => version)),
      },
    ),
    child: _Version(isDeleted: deleted),
  );
}

class _Version extends StatelessWidget {
  const _Version({required this.isDeleted});

  final bool isDeleted;

  @override
  Widget build(BuildContext context) => switch (context.state(openVersion)) {
    VersionOpening() => const _Closed(child: Working()),
    VersionFailed(:final reason) => _Closed(child: Reason(reason)),
    VersionOpened(:final content, :final writtenAtMillis) => _Opened(
      content: content,
      writtenAtMillis: writtenAtMillis,
      isDeleted: isDeleted,
    ),
  };
}

class _Closed extends StatelessWidget {
  const _Closed({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => CardPage(
    title: "As it was",
    dock: [
      RoundButton.close(onPressed: () => Navigator.of(context).maybePop()),
    ],
    children: [child],
  );
}

class _Opened extends StatelessWidget {
  const _Opened({
    required this.content,
    required this.writtenAtMillis,
    required this.isDeleted,
  });

  final EntryContent content;

  final int writtenAtMillis;

  final bool isDeleted;

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (ctx) => Caffeine.of(ctx).fork(
      overrides: <StoreOverride>{
        revealedField,
        revealedImages,
        fieldFocused,
        imageTapped,
        draft.overrideWith(
          Store<EntryDraft>.accum((_) => EntryDraft.of(content)),
        ),
      },
    ),
    child: CardPage.slivers(
      dock: [
        RoundButton.close(onPressed: () => Navigator.of(context).maybePop()),
        _BringBack(content: content, isDeleted: isDeleted),
      ],
      slivers: [
        const SliverToBoxAdapter(child: ChangeNotices()),
        SliverToBoxAdapter(
          child: EntryCards(
            under: "As it was on ${writtenAtMillis.momentIn(context)}",
          ),
        ),
      ],
    ),
  );
}

class _BringBack extends StatelessWidget {
  const _BringBack({required this.content, required this.isDeleted});

  final EntryContent content;

  final bool isDeleted;

  @override
  Widget build(BuildContext context) => PillButton(
    label: "Bring back",
    weight: Weight.leading,
    onPressed: context.state(accountChanges) is ChangesAllowed
        ? () => _bringing(context)
        : null,
  );

  void _bringing(BuildContext context) {
    final scope = Caffeine.of(context);
    final entryId = scope.read(openEntryId);
    if (isDeleted) {
      entryRestored(scope, entryId);
      Navigator.of(context).pop();
      return;
    }
    entrySaved(scope, (entryId: entryId, content: content));
    Navigator.of(context)
      ..pop()
      ..pop();
  }
}
