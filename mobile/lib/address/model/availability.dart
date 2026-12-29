import "package:ownsecret/client/model/call_failure.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";

extension AvailabilityRefusal on AddressAvailability {
  String? get signUpRefusal => switch (this) {
    AddressAvailability.ADDRESS_AVAILABILITY_AVAILABLE => null,
    AddressAvailability.ADDRESS_AVAILABILITY_TAKEN =>
      "This server does not take that address. It may already have an "
          "account, or its owner has not added it. If you have its recovery "
          "phrase, go back and use that.",
    AddressAvailability.ADDRESS_AVAILABILITY_NOT_PERMITTED =>
      "This server does not let that address sign up.",
    _ => CallFailure.refusedReason,
  };

  String? get joinRefusal =>
      this == AddressAvailability.ADDRESS_AVAILABILITY_TAKEN
      ? null
      : "No account on that server has that address.";
}
