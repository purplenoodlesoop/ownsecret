import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/editors.dart";
import "package:ownsecret/entries/store/images.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/reveal.dart";
import "package:ownsecret/entries/widget/field_rows.dart";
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
    LinkPageNothing() => const _Plain(
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(LinkPage.opensNothing, textAlign: TextAlign.center),
        ),
      ),
    ),
    LinkPageFailed(:final reason) => _Plain(child: _Failed(reason: reason)),
  };
}

class _Plain extends StatelessWidget {
  const _Plain({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("OwnSecret")),
    body: child,
  );
}

class _Failed extends StatelessWidget {
  const _Failed({required this.reason});

  final String reason;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Reason(reason),
          FilledButton(
            onPressed: () => linkPageAsked(scope),
            child: const Text("Try again"),
          ),
        ],
      ),
    );
  }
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
    child: Scaffold(
      appBar: AppBar(title: Text(VaultEntry.titleOf(content.name))),
      body: const FieldRows(),
    ),
  );
}
