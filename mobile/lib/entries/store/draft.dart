import "package:caffeine/caffeine.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/entries/model/draft.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/model/image_place.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/generator/model/recipe.dart";
import "package:ownsecret/generator/store/generator.dart";

final draftNamed = Event<String>();

final draftKeyed = Event<({int field, String typed})>();

final draftValued = Event<({int field, String typed})>();

final draftGenerated = Event<({int field, String value})>();

final draftGrew = Event<void>();

final draftGrewWebsite = Event<void>();

final draftGrewCode = Event<void>();

final draftImaged = Event<({ImagePlace place, Bytes image})>();

final draftShrank = Event<int>();

final draftMadeAnew = Event<int>();

final draft = Store<EntryDraft>.accum((ctx) {
  ctx.on(draftNamed).set((typed) => ctx.current.named(typed));
  ctx
      .on(draftKeyed)
      .set((typed) => ctx.current.keyed(typed.field, typed.typed));
  ctx
      .on(draftValued)
      .set((typed) => ctx.current.valued(typed.field, typed.typed));
  ctx
      .on(draftGenerated)
      .set(
        (generated) =>
            ctx.current.generatedInto(generated.field, generated.value),
      );
  ctx.on(draftGrew).set((_) => ctx.current.grown);
  ctx.on(draftGrewWebsite).set((_) => ctx.current.grownWithWebsite);
  ctx.on(draftGrewCode).set((_) => ctx.current.grownWithCode);
  ctx
      .on(draftImaged)
      .set((taken) => ctx.current.imaged(taken.place, taken.image));
  ctx.on(draftShrank).set((field) => ctx.current.without(field));
  ctx
      .on(draftMadeAnew)
      .set(
        (field) => ctx.current.madeAnew(
          field,
          const Recipe().generate(ctx.read(randomness)),
        ),
      );

  ctx.on(entryKept).parallel((kept) async* {
    if (kept.entryId == ctx.read(openEntryId)) {
      yield (now) => now.changed || now.content == kept.content
          ? now.keptAs(kept.content)
          : EntryDraft.of(kept.content, loads: now.loads + 1);
    }
  });

  ctx.on(entries).parallel((held) async* {
    if (ctx.current.changed) {
      return;
    }
    final now = ctx._openIn(held);
    if (now != null && now.content != ctx.current.saved) {
      yield (state) => EntryDraft.of(now.content, loads: state.loads + 1);
    }
  });

  final open = ctx._openIn(ctx.read(entries));
  return open == null
      ? EntryDraft.fresh(ctx.read(openEntryKind).content(ctx.read(randomness)))
      : EntryDraft.of(open.content);
});

extension on StateSource {
  VaultEntry? _openIn(Entries held) =>
      held.entry(read(openEntryId), shared: read(openEntryShared));
}
