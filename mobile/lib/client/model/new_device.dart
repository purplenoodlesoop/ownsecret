import "package:ownsecret/cipher/model/bytes.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" as contract;

extension NewDeviceOf on DeviceSecrets {
  contract.NewDevice announcedAs(String name, {Bytes? vouch}) =>
      contract.NewDevice(
        name: name,
        publicKey: sealingKey?.value,
        signingKey: signingKey.value,
        vouch: vouch?.value,
      );
}
