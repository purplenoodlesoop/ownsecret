import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

import "device.dart";

extension SignedIn on Device {
  SessionSignedIn get signedIn => scope.read(session) as SessionSignedIn;
}
