import "package:freezed_annotation/freezed_annotation.dart";

part "image_place.freezed.dart";

@freezed
sealed class ImagePlace with _$ImagePlace {
  const factory ImagePlace.added() = ImageAdded;

  const factory ImagePlace.replacing(int field) = ImageReplacing;
}
