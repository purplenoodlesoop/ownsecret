import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/entry_content.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;

part "undo.freezed.dart";

@freezed
sealed class History with _$History {
  const factory History.asking() = HistoryAsking;

  const factory History.known(IList<pb.KeptVersion> versions) = HistoryKnown;

  const factory History.unknown(String reason) = HistoryUnknown;
}

@freezed
sealed class OpenVersion with _$OpenVersion {
  const factory OpenVersion.opening() = VersionOpening;

  const factory OpenVersion.opened(EntryContent content, int writtenAtMillis) =
      VersionOpened;

  const factory OpenVersion.failed(String reason) = VersionFailed;

  static const unopenedReason =
      "What the server holds of that version does not open on this device.";
}

@freezed
abstract class DeletedRow with _$DeletedRow {
  const factory DeletedRow({
    required pb.DeletedEntry deleted,
    required EntryContent? content,
  }) = _DeletedRow;

  const DeletedRow._();

  int get daysLeft => switch (deleted.goneAtMillis.toInt() -
      DateTime.now().millisecondsSinceEpoch) {
    final int left when left > 0 => (left / Duration.millisecondsPerDay).ceil(),
    _ => 0,
  };
}

@freezed
sealed class Deleted with _$Deleted {
  const factory Deleted.asking() = DeletedAsking;

  const factory Deleted.known(IList<DeletedRow> rows) = DeletedKnown;

  const factory Deleted.unknown(String reason) = DeletedUnknown;
}
