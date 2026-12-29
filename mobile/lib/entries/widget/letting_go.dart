import "package:caffeine/caffeine.dart";
import "package:flutter/widgets.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/widget/confirm.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/undo/store/kept_days.dart";

extension LettingGo on VaultEntry {
  Future<bool> asksToLetGo(BuildContext context) => shared
      ? Confirm.ask(
          context,
          title: "Drop this entry?",
          question:
              "You give up your own access to $title. Its owner keeps it.",
          act: "Drop",
        )
      : Confirm.ask(
          context,
          title: "Delete this entry?",
          question:
              "$title goes from this account and from everyone it is shared "
              "with.${_comingBack(Caffeine.of(context).read(keptDays))}",
          act: "Delete",
        );

  static String _comingBack(int days) =>
      days == 0 ? "" : " For $days days it can be brought back, under “You”.";

  void letGo(EventSource scope) =>
      shared ? shareDropped(scope, entryId) : entryDeleted(scope, entryId);
}

extension Leaving on VaultEntry {
  Future<void> leaves(BuildContext context) async {
    final scope = Caffeine.of(context);
    final navigator = Navigator.of(context);
    if (await asksToLetGo(context)) {
      letGo(scope);
      navigator.pop();
    }
  }
}
