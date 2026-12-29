import "package:caffeine/caffeine.dart";
import "package:ownsecret/client/store/client.dart";
import "package:ownsecret/gen/ownsecret/v1/common.pb.dart" show Link;
import "package:ownsecret/link/model/link_address.dart";
import "package:ownsecret/link/model/link_page.dart";
import "package:ownsecret/link/model/linking.dart";
import "package:ownsecret/link/store/link_page.dart";
import "package:ownsecret/link/store/linking.dart";

import "dialler.dart";
import "harness.dart";
import "steps.dart";
import "transport.dart";

extension LinkSteps on Device {
  Future<LinkAddress> linked(String entryId) async {
    final made = await scope.after<Linking, LinkingMade>(
      linking,
      () => linkAsked(scope, entryId),
    );
    linkingForgotten(scope);
    await scope.until<Linking, LinkingIdle>(linking);
    await Future<void>.delayed(Harness.glance);
    return made.address;
  }

  Future<LinkAddress?> copiedAgain(Link link) => scope.addressOf(link);
}

extension LinkOpening on Harness {
  Future<LinkPage> opened(LinkAddress address) async {
    final page = Scope(
      overrides: <StoreOverride>{
        linkAddress.overrideWith(Store<LinkAddress?>.accum((_) => address)),
        dialler.overrideWith(
          Store<Dialler>.accum(
            (_) => FakeDialler(() => SharedChannel(channel)),
          ),
        ),
      },
    );
    try {
      return await page.until<LinkPage, LinkPage>(
        linkPage,
        where: (shown) => shown is! LinkPageOpening,
      );
    } finally {
      page.dispose();
    }
  }
}
