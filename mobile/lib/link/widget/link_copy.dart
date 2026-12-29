import "package:flutter/material.dart";
import "package:ownsecret/entries/widget/clipboard.dart";
import "package:ownsecret/link/model/link_address.dart";

extension LinkCopy on LinkAddress {
  Future<void> copiedFrom(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    await SensitiveClipboard.platform.copy(text);
    messenger.showSnackBar(
      const SnackBar(content: Text("Link copied to the clipboard.")),
    );
  }
}
