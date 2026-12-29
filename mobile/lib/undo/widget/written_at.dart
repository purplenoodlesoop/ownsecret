import "package:flutter/material.dart";

extension WrittenAt on int {
  String momentIn(BuildContext context) {
    final words = MaterialLocalizations.of(context);
    final at = DateTime.fromMillisecondsSinceEpoch(this);
    return "${words.formatShortDate(at)}, "
        "${words.formatTimeOfDay(TimeOfDay.fromDateTime(at))}";
  }
}
