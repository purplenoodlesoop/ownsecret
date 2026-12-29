import "package:freezed_annotation/freezed_annotation.dart";

part "refusal.freezed.dart";

@freezed
sealed class ShareRefusal with _$ShareRefusal implements Exception {
  const factory ShareRefusal.ownUnproven() = OwnUnproven;

  const factory ShareRefusal.theirsUnproven() = TheirsUnproven;

  const factory ShareRefusal.unheld() = Unheld;

  const factory ShareRefusal.keyChanged() = KeyChanged;

  const factory ShareRefusal.contactsUnopenable() = ContactsUnopenable;

  const factory ShareRefusal.ownNotMoved() = OwnNotMoved;

  const factory ShareRefusal.stranger() = Stranger;

  const ShareRefusal._();

  String get reason => switch (this) {
    OwnUnproven() =>
      "This account has to give its recovery phrase before it can share.",
    TheirsUnproven() =>
      "That account has to give its recovery phrase before it can be shared "
          "with.",
    Unheld() =>
      "The server's answer about that account does not hold together. "
          "Nothing was sent.",
    KeyChanged() =>
      "That user's key has changed since it was remembered. Nothing was sent.",
    Stranger() =>
      "The server names somebody this account never shared with. Nothing was "
          "sealed to them.",
    OwnNotMoved() =>
      "This account still has keys of the former form. Give its twelve words "
          "once, and it can share with that user.",
    ContactsUnopenable() =>
      "What the server holds of this account's remembered keys does not "
          "open on this device.",
  };
}
