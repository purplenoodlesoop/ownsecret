import "dart:async";

import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/entries/model/kind.dart";
import "package:ownsecret/entries/store/changing.dart";
import "package:ownsecret/entries/store/draft.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/entries/widget/add_field.dart";
import "package:ownsecret/entries/widget/changing_field.dart";
import "package:ownsecret/entries/widget/image_refusal.dart";
import "package:ownsecret/entries/widget/letting_go.dart";
import "package:ownsecret/entries/widget/notices.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";

class ChangingPage extends StatelessWidget {
  const ChangingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final edited = context.state(draft);
    final kind = context.state(openEntryKind);
    return CardPage(
      title: edited.written ? "Change" : kind.named,
      dock: const [_Leave(), _Save()],
      children: [
        const ChangeNotices(),
        const ImageRefusal(),
        TypedField(
          key: ValueKey(("name", edited.loads)),
          label: "Name",
          initial: edited.name,
          onTyped: (typed) => draftNamed(Caffeine.of(context), typed),
        ),
        for (final field in edited.fields)
          ChangingField(
            key: ValueKey(("field", field.id)),
            field: field,
            loads: edited.loads,
          ),
        if (!edited.written && kind == EntryKind.login)
          const Remark(
            "The website is where it fills itself in. Nowhere else.",
          ),
        const AddField(),
        if (edited.written) const _Delete(),
      ],
    );
  }
}

class _Leave extends StatelessWidget {
  const _Leave();

  @override
  Widget build(BuildContext context) => RoundButton.close(
    onPressed: () {
      final scope = Caffeine.of(context);
      final edited = scope.read(draft);
      edited.written && !edited.changed
          ? changeAsked(scope, false)
          : Navigator.of(context).maybePop();
    },
  );
}

class _Save extends StatelessWidget {
  const _Save();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final allowed = context.state(accountChanges) is ChangesAllowed;
    return PillButton(
      label: "Save",
      weight: Weight.leading,
      onPressed: allowed && context.state(draft).unsaved
          ? () => entrySaved(scope, (
              entryId: scope.read(openEntryId),
              content: scope.read(draft).content,
            ))
          : null,
    );
  }
}

class _Delete extends StatelessWidget {
  const _Delete();

  @override
  Widget build(BuildContext context) {
    final entry = context
        .state(entries)
        .entry(context.state(openEntryId), shared: false);
    return Center(
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: Appearance.of(context).onWrong,
        ),
        onPressed:
            entry != null && context.state(accountChanges) is ChangesAllowed
            ? () => unawaited(entry.leaves(context))
            : null,
        child: const Text("Delete this entry"),
      ),
    );
  }
}
