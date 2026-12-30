import "dart:typed_data";

import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/tagged.dart";

part "purpose.freezed.dart";

@freezed
sealed class Purpose with _$Purpose {
  const factory Purpose.entryKey(String entryId) = EntryKeyPurpose;

  const factory Purpose.entryName(String entryId) = EntryNamePurpose;

  const factory Purpose.linkSecret(String linkId) = LinkSecretPurpose;

  const factory Purpose.exportKey(String entryId) = ExportKeyPurpose;

  const factory Purpose.keyMaterial() = KeyMaterialPurpose;

  const factory Purpose.keptSession() = KeptSessionPurpose;

  const factory Purpose.keptSignUp() = KeptSignUpPurpose;

  const Purpose._();

  String get label => switch (this) {
    EntryKeyPurpose() => "entry-key",
    EntryNamePurpose() => "entry-name",
    LinkSecretPurpose() => "link-secret",
    ExportKeyPurpose() => "export-key",
    KeyMaterialPurpose() => "key-material",
    KeptSessionPurpose() => "kept-session",
    KeptSignUpPurpose() => "kept-sign-up",
  };

  Uint8List get context => Tagged.text(switch (this) {
    EntryKeyPurpose(:final entryId) ||
    EntryNamePurpose(:final entryId) ||
    ExportKeyPurpose(:final entryId) => entryId,
    LinkSecretPurpose(:final linkId) => linkId,
    KeyMaterialPurpose() || KeptSessionPurpose() || KeptSignUpPurpose() => "",
  });
}
