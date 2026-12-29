import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/address/model/email_address.dart";
import "package:ownsecret/address/model/server_address.dart";

void main() {
  group("a server address", () {
    test("is an https URL", () {
      expect(
        ServerAddressResult.parse("https://vault.example.org"),
        isA<ServerAddressAccepted>(),
      );
    });

    test("may carry a port", () {
      expect(
        ServerAddressResult.parse("https://vault.example.org:8443"),
        isA<ServerAddressAccepted>(),
      );
    });

    test("may carry a path", () {
      expect(
        ServerAddressResult.parse("https://example.org/vault"),
        isA<ServerAddressAccepted>(),
      );
    });

    test("is not a bare host name", () {
      expect(
        ServerAddressResult.parse("vault.example.org"),
        const ServerAddressResult.refused(ServerAddressProblem.notAUrl),
      );
    });

    test("is not an http URL", () {
      expect(
        ServerAddressResult.parse("http://vault.example.org"),
        const ServerAddressResult.refused(ServerAddressProblem.notHttps),
      );
    });

    test("has a host in it", () {
      expect(
        ServerAddressResult.parse("https:///vault"),
        const ServerAddressResult.refused(ServerAddressProblem.noHost),
      );
    });
  });

  group("an email address", () {
    test("is accepted by its shape", () {
      expect(
        EmailAddressResult.parse("ann@example.org"),
        isA<EmailAddressAccepted>(),
      );
    });

    test("is refused when it is not shaped like one", () {
      expect(
        EmailAddressResult.parse("ann"),
        const EmailAddressResult.refused(EmailAddressProblem.notOneAt),
      );
      expect(
        EmailAddressResult.parse("@example.org"),
        const EmailAddressResult.refused(EmailAddressProblem.noLocalPart),
      );
      expect(
        EmailAddressResult.parse("ann@example"),
        const EmailAddressResult.refused(EmailAddressProblem.noDomain),
      );
      expect(
        EmailAddressResult.parse("ann@example..org"),
        const EmailAddressResult.refused(EmailAddressProblem.emptyDomainLabel),
      );
      expect(
        EmailAddressResult.parse("a nn@example.org"),
        const EmailAddressResult.refused(EmailAddressProblem.hasSpace),
      );
    });

    test("is one address whatever its letter case", () {
      expect(
        EmailAddressResult.parse("Ann@Example.ORG"),
        EmailAddressResult.parse("ann@example.org"),
      );
    });
  });
}
