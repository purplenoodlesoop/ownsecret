import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/address/widget/server_field.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/reason.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/model/joining.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signin/store/joining.dart";
import "package:ownsecret/signin/store/sign_in.dart";

class SignInContent extends StatelessWidget {
  const SignInContent({super.key});

  @override
  Widget build(BuildContext context) {
    final form = context.state(signInForm);
    final asking = context.state(joining) is JoiningAsking;
    final scope = Caffeine.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text("OwnSecret")),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ServerField(
            initial: form.server,
            onTyped: (text) => signInServerTyped(scope, text),
          ),
          TypedField(
            label: "Email address",
            initial: form.email,
            hint: "name@example.org",
            onTyped: (text) => signInEmailTyped(scope, text),
          ),
          if (form.error case final String said) Reason(said),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: asking ? null : () => signInJoinAsked(scope),
            child: const Text("Ask a signed-in device to let this one in"),
          ),
          TextButton(
            onPressed: () => entranceOpened(scope, const Entrance.recovering()),
            child: const Text("Use the recovery phrase"),
          ),
          const Divider(height: 32),
          TextButton(
            onPressed: () => entranceOpened(scope, const Entrance.signingUp()),
            child: const Text("Make a new account"),
          ),
          if (asking)
            const Padding(padding: EdgeInsets.only(top: 16), child: Working()),
        ],
      ),
    );
  }
}
