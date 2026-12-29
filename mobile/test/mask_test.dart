import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/model/mask.dart";

void main() {
  test("a value of one line is masked to the length of that line", () {
    expect("swordfish".masked, "•••••••••");
  });

  test("a value keeps its line breaks and nothing else of itself", () {
    expect("one\nthree".masked, "•••\n•••••");
  });

  test("a line of its own is left to a line break with nothing after it", () {
    expect("one\n".masked, "•••\n");
  });

  test("spaces are masked as every other character is", () {
    expect("a b\n  ".masked, "•••\n••");
  });

  test("a value holding nothing is masked to nothing", () {
    expect("".masked, "");
  });
}
