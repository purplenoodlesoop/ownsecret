import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "write.freezed.dart";

@freezed
sealed class Write with _$Write {
  const factory Write.idle() = WriteIdle;

  const factory Write.working() = WriteWorking;

  const factory Write.failed(String reason) = WriteFailed;

  const factory Write.listed({
    required int saved,
    @Default(ISetConst<String>({})) ISet<String> unsaved,
    @Default("") String reason,
  }) = WriteListed;

  const Write._();

  ISet<String> get left => switch (this) {
    WriteListed(:final unsaved) => unsaved,
    WriteIdle() || WriteWorking() || WriteFailed() => const ISetConst({}),
  };
}

extension Told on WriteListed {
  String get outcome {
    final all = saved + unsaved.length;
    return unsaved.isEmpty
        ? "$saved ${saved == 1 ? "entry was" : "entries were"} saved."
        : "$saved of $all entries were saved, and ${unsaved.length} "
              "${unsaved.length == 1 ? "was" : "were"} not. $reason";
  }
}
