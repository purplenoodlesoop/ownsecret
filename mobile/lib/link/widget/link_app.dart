import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/link/model/link_address.dart";
import "package:ownsecret/link/store/link_page.dart";
import "package:ownsecret/link/widget/link_screen.dart";

class LinkApp extends StatelessWidget {
  const LinkApp({required this.address, super.key});

  final LinkAddress address;

  @override
  Widget build(BuildContext context) => Caffeine(
    scopeFactory: (_) => Scope(
      overrides: <StoreOverride>{
        linkAddress.overrideWith(Store<LinkAddress?>.accum((_) => address)),
      },
    ),
    child: MaterialApp(
      title: "OwnSecret",
      theme: Appearance.light.theme,
      darkTheme: Appearance.dark.theme,
      home: const LinkScreen(),
    ),
  );
}
