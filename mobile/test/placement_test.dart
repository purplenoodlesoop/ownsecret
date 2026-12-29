import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/widget/placement.dart";

void main() {
  group("where a value stands", () {
    test("beside its key while it holds no line break", () {
      expect(ValuePlacement.of("swordfish"), ValuePlacement.besideItsKey);
      expect(ValuePlacement.of("x" * 400), ValuePlacement.besideItsKey);
    });

    test("beside its key while it is empty", () {
      expect(ValuePlacement.of(""), ValuePlacement.besideItsKey);
    });

    test("under its key once it holds one", () {
      expect(ValuePlacement.of("one\ntwo"), ValuePlacement.underItsKey);
      expect(ValuePlacement.of("\n"), ValuePlacement.underItsKey);
      expect(ValuePlacement.of("one\n"), ValuePlacement.underItsKey);
    });
  });
}
