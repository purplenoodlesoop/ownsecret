import "package:caffeine/caffeine.dart";
import "package:ownsecret/contacts/store/digits.dart";
import "package:ownsecret/contacts/store/exchange.dart";
import "package:ownsecret/devices/store/approvals.dart";
import "package:ownsecret/devices/store/cut_off.dart";
import "package:ownsecret/devices/store/devices.dart";
import "package:ownsecret/devices/store/leaving.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/entries/store/search.dart";
import "package:ownsecret/entries/store/writes.dart";
import "package:ownsecret/fill/store/arrivals.dart";
import "package:ownsecret/fill/store/filling.dart";
import "package:ownsecret/phrase/store/recognition.dart";
import "package:ownsecret/renewal/store/renewal_ask.dart";
import "package:ownsecret/renewal/store/renewing.dart";
import "package:ownsecret/server/store/settling.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/share/store/shares.dart";
import "package:ownsecret/signin/store/entrance.dart";
import "package:ownsecret/signin/store/joining.dart";
import "package:ownsecret/signin/store/recovery.dart";
import "package:ownsecret/signin/store/sign_in.dart";
import "package:ownsecret/signup/store/sign_up.dart";
import "package:ownsecret/sync/store/watch.dart";
import "package:ownsecret/transfer/store/transfer.dart";
import "package:ownsecret/unlock/store/unlock.dart";

extension Waking on Scope {
  void wake() => this
    ..read(unlock)
    ..read(session)
    ..read(reach)
    ..read(entrance)
    ..read(signInForm)
    ..read(joining)
    ..read(recovery)
    ..read(signUp)
    ..read(devices)
    ..read(cutOff)
    ..read(recognition)
    ..read(approvals)
    ..read(leaving)
    ..read(entries)
    ..read(search)
    ..read(write)
    ..read(invite)
    ..read(transfer)
    ..read(filling)
    ..read(arrivals)
    ..read(exchange)
    ..read(invitationDigits)
    ..read(renewalAsk)
    ..read(renewing)
    ..read(settled)
    ..read(watching);
}
