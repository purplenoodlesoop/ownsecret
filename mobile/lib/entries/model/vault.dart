import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:grpc/grpc.dart";
import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/client/model/classified.dart";
import "package:ownsecret/devices/model/cut_off_parts.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/share.pb.dart" as pb;

part "vault.freezed.dart";

enum VaultProblem {
  unreachable,
  noSuchAccount,
  alreadyShared,
  stale,
  overtaken,
  gone,
  sealed,
  refused,
}

@freezed
abstract class VaultFailure with _$VaultFailure implements Exception {
  const factory VaultFailure(VaultProblem problem, String detail) =
      _VaultFailure;

  const VaultFailure._();

  factory VaultFailure.of(GrpcError error) => VaultFailure(switch (error.code) {
    _ when error.isTransportFailure => VaultProblem.unreachable,
    StatusCode.deadlineExceeded => VaultProblem.unreachable,
    StatusCode.notFound => VaultProblem.noSuchAccount,
    StatusCode.alreadyExists => VaultProblem.alreadyShared,
    StatusCode.aborted => VaultProblem.stale,
    StatusCode.failedPrecondition => VaultProblem.overtaken,
    _ => VaultProblem.refused,
  }, error.message ?? "The server refused the call.");

  bool get worthReadingAgain =>
      problem == VaultProblem.overtaken ||
      problem == VaultProblem.stale ||
      problem == VaultProblem.noSuchAccount;

  static const goneReason =
      "That entry is gone: it was deleted on another device.";

  static const unopenedReason =
      "What the server holds of that entry does not open on this device.";

  String get reason => switch (problem) {
    VaultProblem.unreachable => CallFailure.unreachableReason,
    VaultProblem.noSuchAccount ||
    VaultProblem.alreadyShared ||
    VaultProblem.stale ||
    VaultProblem.overtaken ||
    VaultProblem.gone ||
    VaultProblem.sealed ||
    VaultProblem.refused => detail,
  };
}

abstract interface class Vault {
  Future<pb.ListEntriesResponse> list();

  Future<pb.Entry> create({
    required String entryId,
    required Bytes sealedContent,
    required Bytes sealedEntryKey,
  });

  Future<pb.Entry> write({
    required String entryId,
    required Bytes sealedContent,
    required int version,
    IList<pb.SealedEntryKey> entryKeys = const IListConst([]),
    IList<pb.SealedLinkKey> linkKeys = const IListConst([]),
  });

  Future<void> erase(String entryId, {int keptVersion = 0});

  Future<int> keptDays();

  Future<void> keepVersion({
    required String entryId,
    required int version,
    required Bytes sealedContent,
    required Bytes sealedEntryKey,
  });

  Future<pb.ListVersionsResponse> versions({String entryId = ""});

  Future<pb.ReadVersionResponse> readVersion({
    required String entryId,
    required int version,
  });

  Future<pb.Entry> restore(String entryId);

  Future<pb.LookupRecipientResponse> lookUp(String email);

  Future<void> invite({
    required String entryId,
    required String email,
    required Bytes sealedEntryKey,
    required Bytes sealedName,
    Bytes? commitment,
    pb.SealedContacts? contacts,
  });

  Future<pb.Entry> accept(String entryId);

  Future<pb.ListSharesResponse> sharesOf(String entryId);

  Future<void> revoke({
    required String entryId,
    required String email,
    required int version,
    required Bytes sealedContent,
    required IList<pb.SealedEntryKey> entryKeys,
    required IList<pb.SealedLinkKey> linkKeys,
  });

  Future<pb.Link> makeLink({
    required String linkId,
    required String entryId,
    required Bytes sealedEntryKey,
    required Bytes sealedSecret,
  });

  Future<void> revokeLink({
    required String entryId,
    required String linkId,
    required int version,
    required Bytes sealedContent,
    required IList<pb.SealedEntryKey> entryKeys,
    required IList<pb.SealedLinkKey> linkKeys,
  });

  Future<void> drop(String entryId);

  Future<void> cutOff(CutOffParts parts);

  Future<bool> takesPresentKeys();

  Future<pb.ListDevicesResponse> devices();

  Future<void> renewDevice({required Bytes sealingKey, required Bytes vouch});

  Future<void> welcomeDevice(pb.SealedKeyMaterial keyMaterial);

  Future<void> answer({required String entryId, required Bytes answer});

  Future<void> reveal({
    required String entryId,
    required String email,
    required Bytes opening,
  });

  Future<pb.GetContactsResponse> contacts();

  Future<void> writeContacts(pb.SealedContacts contacts);

  Future<Bytes> accountKeyProof();
}
