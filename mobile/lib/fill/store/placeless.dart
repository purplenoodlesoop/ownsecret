import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/services.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/fill/model/known_sites.dart";
import "package:ownsecret/fill/model/login_fields.dart";
import "package:ownsecret/fill/model/site.dart";
import "package:ownsecret/fill/store/filling.dart";
import "package:ownsecret/session/store/session.dart";

final placelessEntries = Store<IList<VaultEntry>>.derive(
  (source) => Entries.inNameOrder(
    source
        .read(entries)
        .owned
        .where(
          (entry) =>
              entry.content.password != null && entry.content.sites.isEmpty,
        ),
  ),
);

final knownSitesRead = Event<void>();

final knownSites = Store<KnownSites?>.accum((ctx) {
  ctx.on(knownSitesRead).drop((_) async* {
    final listed = await rootBundle.loadString(KnownSites.asset);
    yield (_) => KnownSites.of(listed);
  });
  knownSitesRead(ctx);
  return null;
});

final websiteRefused = Event<String>();

final websitesRefused = Store<ISet<String>>.accum((ctx) {
  ctx.on(websiteRefused).set((entryId) => ctx.current.add(entryId));
  ctx.on(session).set((_) => const ISetConst<String>({}));
  return const ISetConst<String>({});
});

final websitesProposed = Store<IMap<String, String>>.derive((source) {
  final known = source.read(knownSites);
  final picks = source.read(filling).picks;
  final refused = source.read(websitesRefused);
  return IMap.fromEntries(
    source
        .read(placelessEntries)
        .where((entry) => !refused.contains(entry.entryId))
        .map((entry) {
          final picked = picks
              .where((pick) => pick.entryId == entry.entryId)
              .map((pick) => pick.site)
              .nonNulls
              .firstOrNull;
          final host = known?.hostOf(entry.content.name);
          final address =
              picked ??
              entry.content.suggested?.host ??
              (host == null ? null : "https://$host");
          return address == null ? null : MapEntry(entry.entryId, address);
        })
        .nonNulls,
  );
});

final websiteTyped = Event<({String entryId, String address})>();

final websitesTyped = Store<IMap<String, String>>.accum((ctx) {
  ctx
      .on(websiteTyped)
      .set((typed) => ctx.current.add(typed.entryId, typed.address));
  ctx.on(websiteRefused).set((entryId) => ctx.current.remove(entryId));
  ctx.on(session).set((_) => const IMapConst<String, String>({}));
  return const IMapConst<String, String>({});
});

final websitesShown = Store<IMap<String, String>>.derive(
  (source) => source
      .read(websitesProposed)
      .addAll(source.read(websitesTyped))
      .map((entryId, address) => MapEntry(entryId, address.trim()))
      .where((entryId, address) => Site.of(address) != null),
);
