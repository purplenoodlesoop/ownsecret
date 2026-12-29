import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/signin/model/entrance.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signin/widget/join_waiting_content.dart";
import "package:ownsecret/signin/widget/recover_content.dart";
import "package:ownsecret/signin/widget/sign_in_content.dart";
import "package:ownsecret/signup/widget/sign_up_content.dart";

class EntranceScreen extends StatelessWidget {
  const EntranceScreen({super.key});

  @override
  Widget build(BuildContext context) => switch (context.state(entrance)) {
    EntranceSigningIn() => const SignInContent(),
    EntranceSigningUp() => const SignUpContent(),
    EntranceJoining() => const JoinWaitingContent(),
    EntranceRecovering() => const RecoverContent(),
  };
}
