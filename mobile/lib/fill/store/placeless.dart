import "package:caffeine/caffeine.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:ownsecret/entries/model/entry.dart";
import "package:ownsecret/entries/store/entries.dart";
import "package:ownsecret/fill/model/login_fields.dart";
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

final websiteTyped = Event<({String entryId, String address})>();

final websitesTyped = Store<IMap<String, String>>.accum((ctx) {
  ctx
      .on(websiteTyped)
      .set((typed) => ctx.current.add(typed.entryId, typed.address));
  ctx.on(session).set((_) => const IMapConst<String, String>({}));
  return const IMapConst<String, String>({});
});
