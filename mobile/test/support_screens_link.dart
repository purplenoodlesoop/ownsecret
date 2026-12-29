import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:flutter_test/flutter_test.dart";
import "package:ownsecret/entries/widget/clipboard.dart";
import "package:ownsecret/link/model/link_page.dart";
import "package:ownsecret/link/store/link_page.dart";
import "package:ownsecret/link/widget/link_screen.dart";

extension LinkScreens on WidgetTester {
  List<MethodCall> copiesTaken() {
    final asked = <MethodCall>[];
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SensitiveClipboard.platform.channel,
      (call) async {
        asked.add(call);
        return null;
      },
    );
    addTearDown(
      () => binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SensitiveClipboard.platform.channel,
        null,
      ),
    );
    return asked;
  }

  Widget page(LinkPage shown) => Caffeine(
    scopeFactory: (_) => Scope(
      overrides: <StoreOverride>{
        linkPage.overrideWith(Store<LinkPage>.accum((_) => shown)),
      },
    ),
    child: const MaterialApp(home: LinkScreen()),
  );
}
