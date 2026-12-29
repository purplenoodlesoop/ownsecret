import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/entries/widget/image_field.dart";
import "package:ownsecret/link/model/link_page.dart";

import "fake/images.dart";
import "support_screens_link.dart";

void main() {
  testWidgets("the link page shows the entry as a shared entry is shown", (
    tester,
  ) async {
    final copied = tester.copiesTaken();
    await tester.pumpWidget(
      tester.page(
        LinkPage.opened(
          EntryContent(
            name: "Mail",
            fields: IList([
              const EntryField(key: "Password", value: "swordfish"),
              EntryField.image(key: "Card", image: HeldImageTaker.pixel),
            ]),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text("Password"), findsOne);
    expect(find.text("•••••••••"), findsOne);
    expect(find.byTooltip("Show"), findsNothing);
    expect(find.text("Add field"), findsNothing);
    expect(find.text("Change"), findsNothing);
    expect(find.byType(TextField), findsNothing);
    await tester.tap(find.text("Password"));
    await tester.pumpAndSettle();
    expect(find.text("•••••••••"), findsOne);
    expect(copied.single.arguments, "swordfish");
    expect(find.byType(Image), findsNothing);
    await tester.tap(find.byType(ImageField));
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsOne);
    await tester.tap(find.byType(ImageField));
    await tester.pumpAndSettle();
    expect(find.byType(Image), findsNothing);
  });

  testWidgets("a link that opens nothing says so", (tester) async {
    await tester.pumpWidget(tester.page(const LinkPage.nothing()));
    await tester.pumpAndSettle();
    expect(find.text(LinkPage.opensNothing), findsOne);
  });
}
