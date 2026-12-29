import "package:freezed_annotation/freezed_annotation.dart";

part "device_name.freezed.dart";

@freezed
sealed class DeviceName with _$DeviceName {
  const factory DeviceName.unread() = DeviceNameUnread;

  const factory DeviceName.known(String text) = DeviceNameKnown;
}
