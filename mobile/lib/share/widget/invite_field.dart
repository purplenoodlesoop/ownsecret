import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/pieces.dart";
import "package:ownsecret/contacts/store/contacts.dart";
import "package:ownsecret/entries/store/open.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/model/share.dart";
import "package:ownsecret/share/store/shares.dart";

class InviteField extends StatelessWidget {
  const InviteField({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Autocomplete<String>(
      optionsBuilder: (typed) =>
          scope.read(contacts).contacts.suggestionsFor(typed.text),
      fieldViewBuilder: (_, controller, focus, _) =>
          _Field(controller: controller, focus: focus),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({required this.controller, required this.focus});

  final TextEditingController controller;

  final FocusNode focus;

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final allowed = context.state(accountChanges) is ChangesAllowed;
    final working = context.state(invite) is InviteWorking;
    final usable = allowed && !working;
    return FieldCard(
      trailing: [
        SoftButton(
          onPressed: usable ? () => _invite(scope) : null,
          icon: Icons.arrow_forward_rounded,
          tooltip: "Invite",
        ),
      ],
      child: TextField(
        controller: controller,
        focusNode: focus,
        enabled: usable,
        keyboardType: TextInputType.emailAddress,
        autocorrect: false,
        enableSuggestions: false,
        onSubmitted: (_) => _invite(scope),
        scrollPadding: FieldLook.scrollPadding(context),
        style: Theme.of(context).textTheme.labelMedium,
        decoration: FieldLook.of(
          context,
          label: "Invite by address",
          hint: "name@example.org",
        ),
      ),
    );
  }

  void _invite(Scope scope) => inviteAsked(scope, (
    entryId: scope.read(openEntryId),
    email: controller.text,
  ));
}
