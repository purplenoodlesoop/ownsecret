import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/address/store/served_from.dart";
import "package:ownsecret/app/widget/field.dart";

class ServerField extends StatelessWidget {
  const ServerField({required this.initial, required this.onTyped, super.key});

  final String initial;

  final void Function(String) onTyped;

  @override
  Widget build(BuildContext context) => context.state(servedFrom).isEmpty
      ? TypedField(
          label: "Server address",
          initial: initial,
          hint: "https://example.org",
          onTyped: onTyped,
        )
      : const SizedBox.shrink();
}
