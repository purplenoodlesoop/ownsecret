import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/widgets.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/entries.dart";

final searchTyped = Event<String>();

final searchField = Store<TextEditingController>.accum((ctx) {
  final controller = TextEditingController();
  ctx.on(ctx.dispose).run((_) => controller.dispose());
  return controller;
});

final search = Store<String>.accum((ctx) {
  ctx.on(searchTyped).set((typed) => typed);
  return "";
});

final listed = Store<IList<ListRow>>.derive(
  (source) => source.read(entries).rowsFor(source.read(search)),
);
