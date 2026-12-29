import "dart:typed_data";

import "package:fixnum/fixnum.dart";
import "package:ownsecret/cipher/model/cipher.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart" as pb;

extension MessageRoom on EntryContent {
  static const serverTakes = 16 * 1024 * 1024;

  static const readersRoomedFor = 64;

  static const _longestAddress = 254;

  bool fitsOneMessage(String entryId) =>
      writeAsLargeAsAny(entryId).writeToBuffer().length <= serverTakes;

  pb.UpdateEntryRequest writeAsLargeAsAny(String entryId) =>
      pb.UpdateEntryRequest(
        entryId: entryId,
        sealedContent: Uint8List(Cipher.wrappedLength(plain.length)),
        version: Int64.MAX_VALUE,
        entryKeys: List.generate(
          readersRoomedFor,
          (_) => pb.SealedEntryKey(
            email: "@" * _longestAddress,
            sealedEntryKey: Uint8List(Cipher.sealedLength(EntryKey.length)),
          ),
        ),
      );
}
