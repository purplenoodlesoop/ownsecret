import "package:flutter/widgets.dart";
import "package:flutter_web_plugins/url_strategy.dart";
import "package:ownsecret/app/app.dart";
import "package:ownsecret/link/model/link_address.dart";
import "package:ownsecret/link/widget/link_app.dart";
import "package:ownsecret/update/store/updates.dart";

@pragma("vm:entry-point")
void updateUnseen() => receiveUpdate();

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  switch (LinkAddress.of(Uri.base)) {
    case final LinkAddress address:
      setUrlStrategy(null);
      runApp(LinkApp(address: address));
    case null:
      runApp(const OwnSecretApp());
  }
}
