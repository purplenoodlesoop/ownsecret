import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/transfer/model/transfer.dart";

import "fake/entries.dart";
import "fake/harness.dart";
import "fake/holder_steps.dart";
import "fake/steps.dart";
import "fake/transferring.dart";

void main() {
  final scan = Bytes.of(List<int>.generate(4096, (at) => at % 251));
  final pictured = EntryContent(
    name: "Passport",
    fields: IList<EntryField>([
      const EntryField(key: "Number", value: "X1"),
      EntryField.image(key: "Scan", image: scan),
    ]),
  );

  test(
    "an image saved on one device is there on the account's other",
    () async {
      final harness = await Harness.start();
      addTearDown(harness.stop);
      final (first, second, _) = await harness.twoDevices();
      final entryId = await first.saved(pictured, 30);
      final held = await second.untilListed(
        (listed) => listed.any((entry) => entry.entryId == entryId),
      );
      expect(held.single.content, pictured);
    },
  );

  test(
    "an image comes through an export imported by another account",
    () async {
      final given = await Transferring.start();
      addTearDown(given.harness.stop);
      final Transferring(:ann, :hers, :his, :hersExported, :hisImport) = given;
      await hers.saved(pictured, 31);
      his.imports.picked.value = await hersExported();
      expect(
        await hisImport(ann.phrase.text),
        const Transfer.done("One entry imported."),
      );
      final held = await his.untilListed((listed) => listed.length == 1);
      expect(held.single.content, pictured);
    },
  );

  test("an image reaches the user its entry is shared with", () async {
    final given = await Transferring.start();
    addTearDown(given.harness.stop);
    final Transferring(:hers, :his, :hersInvited) = given;
    final entryId = await hers.saved(pictured, 32);
    await hersInvited(entryId);
    final held = await his.untilListed(
      (listed) => listed.any((entry) => entry.entryId == entryId),
    );
    expect(held.single.content, pictured);
    expect(held.single.shared, isTrue);
  });
}
