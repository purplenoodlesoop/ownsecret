import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/address/model/email_address.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/signup/model/new_account.dart";

part "session.freezed.dart";

@freezed
sealed class Session with _$Session {
  const factory Session.unread() = SessionUnread;

  const factory Session.signedOut({NewAccount? begun}) = SessionSignedOut;

  const factory Session.signedIn({
    required Account account,
    required DeviceSecrets device,
    required KeyMaterial material,
  }) = SessionSignedIn;

  const Session._();

  KeyMaterial? get held => switch (this) {
    SessionSignedIn(:final material) => material,
    SessionUnread() || SessionSignedOut() => null,
  };

  Session servedFrom(String origin) => switch (this) {
    SessionSignedIn(:final account) && final SessionSignedIn held
        when origin.isNotEmpty &&
            !account.server.reaches(ServerAddress(text: origin)) =>
      held.copyWith(
        account: account.copyWith(server: ServerAddress(text: origin)),
      ),
    _ => this,
  };

  EmailAddress? get address => switch (this) {
    SessionSignedIn(:final account) => account.email,
    SessionUnread() || SessionSignedOut() => null,
  };
}
