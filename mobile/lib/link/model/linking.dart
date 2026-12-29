import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/link/model/link_address.dart";

part "linking.freezed.dart";

@freezed
sealed class Linking with _$Linking {
  const factory Linking.idle() = LinkingIdle;

  const factory Linking.working() = LinkingWorking;

  const factory Linking.made(LinkAddress address) = LinkingMade;

  const factory Linking.failed(String reason) = LinkingFailed;
}
