import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";

part "devices.freezed.dart";

@freezed
sealed class Devices with _$Devices {
  const factory Devices.unread() = DevicesUnread;

  const factory Devices.listed({
    required IList<Device> devices,
    required String currentDeviceId,
  }) = DevicesListed;

  const factory Devices.failed(String reason) = DevicesFailed;

  const Devices._();

  bool isThisDevice(Device device) => switch (this) {
    DevicesListed(:final currentDeviceId) => device.deviceId == currentDeviceId,
    _ => false,
  };
}
