import "package:caffeine/caffeine.dart";
import "package:ownsecret/entries/store/changing.dart";
import "package:ownsecret/entries/store/writes.dart";

typedef FieldFocus = ({int field, bool has});

extension Revealing on FieldFocus {
  int? revealedAfter(int? revealed) =>
      has ? field : (revealed == field ? null : revealed);
}

final fieldFocused = Event<FieldFocus>();

final revealedField = Store<int?>.accum((ctx) {
  ctx.on(fieldFocused).set((focus) => focus.revealedAfter(ctx.current));
  ctx.on(changeAsked).set((_) => null);
  ctx.on(entryKept).set((_) => null);
  return null;
});
