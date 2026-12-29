import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/entries/model/message_room.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart" as pb;

part "cut_off_parts.freezed.dart";

@freezed
abstract class CutOffParts with _$CutOffParts {
  const factory CutOffParts({
    required IList<pb.StageCutOffRequest> staged,
    required pb.CutOffDeviceRequest last,
  }) = _CutOffParts;

  factory CutOffParts.of(
    pb.CutOffDeviceRequest whole, {
    required String cutOffId,
    int room = MessageRoom.serverTakes,
  }) {
    if (whole.writeToBuffer().length <= room) {
      return CutOffParts(staged: const IListConst([]), last: whole);
    }
    return CutOffParts(
      staged: _grouped(whole.entries, room ~/ 2)
          .map(
            (entries) =>
                pb.StageCutOffRequest(cutOffId: cutOffId, entries: entries),
          )
          .toIList(),
      last: whole.deepCopy()
        ..entries.clear()
        ..cutOffId = cutOffId
        ..stagedEntries = whole.entries.length,
    );
  }

  static IList<IList<pb.ResealedEntry>> _grouped(
    Iterable<pb.ResealedEntry> entries,
    int room,
  ) => entries.fold<({IList<IList<pb.ResealedEntry>> groups, int taken})>(
    (groups: const IListConst<IList<pb.ResealedEntry>>([]), taken: 0),
    (held, entry) {
      final size = entry.writeToBuffer().length;
      final last = held.groups.lastOrNull;
      return last != null && held.taken + size <= room
          ? (
              groups: held.groups.removeLast().add(last.add(entry)),
              taken: held.taken + size,
            )
          : (groups: held.groups.add(IList([entry])), taken: size);
    },
  ).groups;
}
