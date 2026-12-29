import "package:freezed_annotation/freezed_annotation.dart";

part "image_taking.freezed.dart";

@freezed
sealed class ImageTaking with _$ImageTaking {
  const factory ImageTaking.idle() = ImageIdle;

  const factory ImageTaking.refused(String reason) = ImageRefused;

  static const tooLarge =
      "That image is too large: with it, this entry would be more than the "
      "server takes in one message. The entry is as it was.";

  static const holdsNoCode =
      "No QR code of a one-time code was found in that picture.";

  static const unread = "That image could not be read. The entry is as it was.";
}
