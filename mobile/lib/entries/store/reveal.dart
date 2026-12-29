import "package:caffeine/caffeine.dart";

typedef FieldFocus = ({int field, bool has});

extension Revealing on FieldFocus {
  int? revealedAfter(int? revealed) =>
      has ? field : (revealed == field ? null : revealed);
}

final fieldFocused = Event<FieldFocus>();

final revealedField = Store<int?>.accum((ctx) {
  ctx.on(fieldFocused).set((focus) => focus.revealedAfter(ctx.current));
  return null;
});
