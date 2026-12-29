import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/transfer/model/export_file.dart";
import "package:ownsecret/transfer/model/keepass_database.dart";

part "transfer.freezed.dart";

@freezed
sealed class Picked with _$Picked {
  const factory Picked.export(ExportFile file) = PickedExport;

  const factory Picked.keepass(KeepassKind kind, Bytes bytes) = PickedKeepass;
}

@freezed
sealed class Transfer with _$Transfer {
  const factory Transfer.idle() = TransferIdle;

  const factory Transfer.working() = TransferWorking;

  const factory Transfer.needing(Picked picked) = TransferNeeding;

  const factory Transfer.done(String outcome) = TransferDone;

  const factory Transfer.failed(String reason) = TransferFailed;
}
