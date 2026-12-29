import "package:caffeine/caffeine.dart";
import "package:ownsecret/entries/model/value_editors.dart";
import "package:ownsecret/entries/store/draft.dart";

final valueEditors = Store<ValueEditors>.accum((ctx) {
  ctx
    ..on(draft).set((edited) => ctx.current.followed(edited))
    ..on(ctx.dispose).run((_) => ctx.current.close());
  return const ValueEditors().followed(ctx.read(draft));
});
