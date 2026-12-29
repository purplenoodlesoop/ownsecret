import "package:freezed_annotation/freezed_annotation.dart";

part "sign_in.freezed.dart";

@freezed
abstract class SignInForm with _$SignInForm {
  const SignInForm._();

  const factory SignInForm({
    @Default("") String server,
    @Default("") String email,
    String? error,
  }) = _SignInForm;

  SignInForm withServer(String text) => SignInForm(server: text, email: email);

  SignInForm withEmail(String text) => SignInForm(server: server, email: text);

  SignInForm refusedWith(String reason) =>
      SignInForm(server: server, email: email, error: reason);
}
