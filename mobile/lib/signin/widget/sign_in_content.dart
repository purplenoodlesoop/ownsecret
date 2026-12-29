import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/address/widget/server_field.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signin/store/joining.dart";
import "package:ownsecret/signin/store/sign_in.dart";
import "package:ownsecret/update/widget/update_notice.dart";

class SignInContent extends StatelessWidget {
  const SignInContent({super.key});

  @override
  Widget build(BuildContext context) {
    final form = context.state(signInForm);
    final asking = context.state(joining) is JoiningAsking;
    final scope = Caffeine.of(context);
    return CardPage(
      title: "OwnSecret",
      dock: [
        PillButton(
          onPressed: asking ? null : () => signInJoinAsked(scope),
          label: "Ask a signed-in device to let this one in",
          weight: Weight.leading,
        ),
      ],
      children: [
        const UpdateNotice(),
        ServerField(
          initial: form.server,
          onTyped: (text) => signInServerTyped(scope, text),
        ),
        TypedField(
          label: "Email address",
          initial: form.email,
          hint: "name@example.org",
          keyboard: TextInputType.emailAddress,
          onTyped: (text) => signInEmailTyped(scope, text),
        ),
        if (form.error case final String said) Reason(said),
        if (asking) const Working(),
        const SectionName("Or"),
        WideCard(
          icon: Icons.notes_rounded,
          name: "Use the recovery phrase",
          under: "The twelve words bring the account back",
          onTap: () => entranceOpened(scope, const Entrance.recovering()),
        ),
        WideCard(
          icon: Icons.add_rounded,
          name: "Make a new account",
          under: "On a server you or a friend runs",
          onTap: () => entranceOpened(scope, const Entrance.signingUp()),
        ),
      ],
    );
  }
}
