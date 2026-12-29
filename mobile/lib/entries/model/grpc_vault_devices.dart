import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/devices/model/cut_off_parts.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as pb;
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart" as pb;

mixin GrpcVaultDevices implements Vault {
  Future<T> calling<T>(
    Future<T> Function(OwnSecretClient client) call, {
    bool settling = false,
  });

  @override
  Future<bool> takesPresentKeys() =>
      calling((client) => client.takesPresentKeys());

  @override
  Future<pb.ListDevicesResponse> devices() => calling(
    (client) => client.devices.listDevices(
      pb.ListDevicesRequest(),
      options: client.unary(),
    ),
  );

  @override
  Future<void> renewDevice({required Bytes sealingKey, required Bytes vouch}) =>
      calling(
        (client) => client.devices.renewDevice(
          pb.RenewDeviceRequest(
            sealingKey: sealingKey.value,
            vouch: vouch.value,
          ),
          options: client.unary(),
        ),
      );

  @override
  Future<void> welcomeDevice(pb.SealedKeyMaterial keyMaterial) => calling(
    (client) => client.devices.welcomeDevice(
      pb.WelcomeDeviceRequest(keyMaterial: keyMaterial),
      options: client.unary(),
    ),
  );

  @override
  Future<void> cutOff(CutOffParts parts) async {
    for (final part in parts.staged) {
      await calling(
        (client) => client.devices.stageCutOff(part, options: client.unary()),
      );
    }
    await calling(
      (client) =>
          client.devices.cutOffDevice(parts.last, options: client.unary()),
      settling: true,
    );
  }
}
