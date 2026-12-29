import "package:freezed_annotation/freezed_annotation.dart";

part "email_address.freezed.dart";
part "email_address.g.dart";

@freezed
abstract class EmailAddress with _$EmailAddress {
  const EmailAddress._();

  const factory EmailAddress({required String text}) = _EmailAddress;

  factory EmailAddress.fromJson(Map<String, Object?> json) =>
      _$EmailAddressFromJson(json);
}

enum EmailAddressProblem {
  notOneAt("An address is shaped like name@example.org."),
  noLocalPart("There is nothing before the @."),
  noDomain("There is no domain after the @."),
  emptyDomainLabel("That domain has an empty part."),
  hasSpace("An address has no spaces in it.");

  const EmailAddressProblem(this.refusal);

  final String refusal;
}

@freezed
sealed class EmailAddressResult with _$EmailAddressResult {
  const factory EmailAddressResult.accepted(EmailAddress address) =
      EmailAddressAccepted;

  const factory EmailAddressResult.refused(EmailAddressProblem problem) =
      EmailAddressRefused;

  factory EmailAddressResult.parse(String raw) {
    final trimmed = raw.trim();
    if (trimmed.contains(RegExp(r"\s"))) {
      return const EmailAddressResult.refused(EmailAddressProblem.hasSpace);
    }
    final parts = trimmed.split("@");
    if (parts.length != 2) {
      return const EmailAddressResult.refused(EmailAddressProblem.notOneAt);
    }
    if (parts.first.isEmpty) {
      return const EmailAddressResult.refused(EmailAddressProblem.noLocalPart);
    }
    final labels = parts.last.split(".");
    if (labels.length < 2) {
      return const EmailAddressResult.refused(EmailAddressProblem.noDomain);
    }
    if (labels.any((label) => label.isEmpty)) {
      return const EmailAddressResult.refused(
        EmailAddressProblem.emptyDomainLabel,
      );
    }
    return EmailAddressResult.accepted(
      EmailAddress(text: trimmed.toLowerCase()),
    );
  }
}
