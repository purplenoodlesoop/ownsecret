import "package:freezed_annotation/freezed_annotation.dart";

part "keepass_unreadable.freezed.dart";

@freezed
abstract class KeepassUnreadable with _$KeepassUnreadable implements Exception {
  const factory KeepassUnreadable(String reason) = _KeepassUnreadable;

  static const wrongPassword = "That password does not open that database.";

  static const unreadable = "That KeePass database could not be read.";

  static const notInThisBrowser =
      "This browser cannot read a KeePass database. Import it in the OwnSecret "
      "app, or in Chrome, Edge or Firefox: what is imported there shows up "
      "here as well.";
}
