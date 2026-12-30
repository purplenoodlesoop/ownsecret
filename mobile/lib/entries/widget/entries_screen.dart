import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:caffeine/caffeine.dart";
import "package:flutter/material.dart";
import "package:flutter_caffeine/flutter_caffeine.dart";
import "package:ownsecret/app/router.dart";
import "package:ownsecret/app/theme.dart";
import "package:ownsecret/app/widget/card_page.dart";
import "package:ownsecret/app/widget/dock.dart";
import "package:ownsecret/app/widget/field.dart";
import "package:ownsecret/app/widget/notice.dart";
import "package:ownsecret/contacts/store/exchange.dart";
import "package:ownsecret/entries/store/search.dart";
import "package:ownsecret/entries/widget/entry_rows.dart";
import "package:ownsecret/entries/widget/notices.dart";
import "package:ownsecret/fill/widget/waiting_notice.dart";
import "package:ownsecret/renewal/model/standing.dart";
import "package:ownsecret/renewal/store/renewing.dart";
import "package:ownsecret/server/store/settling.dart";
import "package:ownsecret/session/model/reach.dart";
import "package:ownsecret/session/store/session.dart";
import "package:ownsecret/transfer/widget/transfer_notice.dart";
import "package:ownsecret/update/widget/update_notice.dart";

class EntriesScreen extends StatelessWidget {
  const EntriesScreen({super.key});

  @override
  Widget build(BuildContext context) => const CardPage.slivers(
    slivers: [
      SliverToBoxAdapter(child: PageTitle("Secrets")),
      SliverToBoxAdapter(child: _Notices()),
      EntryRows(),
    ],
    dock: [_Search(), _You(), _AddEntry()],
  );
}

class _You extends StatelessWidget {
  const _You();

  @override
  Widget build(BuildContext context) => RoundButton(
    onPressed: () => unawaited(context.router.push(const YouRoute())),
    icon: Icons.person_outline_rounded,
    tooltip: "You",
  );
}

class _AddEntry extends StatelessWidget {
  const _AddEntry();

  @override
  Widget build(BuildContext context) => RoundButton(
    onPressed: context.state(accountChanges) is ChangesAllowed
        ? () => unawaited(context.router.push(const KindRoute()))
        : null,
    icon: Icons.add_rounded,
    tooltip: "Add entry",
    weight: Weight.leading,
  );
}

class _Search extends StatelessWidget {
  const _Search();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    final asked = context.state(search);
    final look = Appearance.of(context);
    final words = Theme.of(context).textTheme;
    return Expanded(
      child: Material(
        color: look.card,
        elevation: 6,
        shadowColor: look.shadow,
        borderRadius: Rounding.dock.all,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: Space.control.size),
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 6),
            child: Row(
              spacing: 11,
              children: [
                Icon(Icons.search_rounded, color: look.ink, size: 24),
                Expanded(
                  child: Named(
                    "Search names and keys",
                    child: TextField(
                      controller: context.state(searchField, listen: false),
                      onChanged: (typed) => searchTyped(scope, typed),
                      textInputAction: TextInputAction.search,
                      style: words.bodyLarge,
                      decoration: InputDecoration(
                        isCollapsed: true,
                        border: InputBorder.none,
                        hintText: "Find",
                        hintStyle: words.bodyLarge?.copyWith(color: look.soft),
                      ),
                    ),
                  ),
                ),
                if (asked.isNotEmpty) const _Empty(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return IconButton(
      onPressed: () {
        scope.read(searchField).clear();
        searchTyped(scope, "");
      },
      icon: const Icon(Icons.close_rounded),
      tooltip: "Clear search",
    );
  }
}

class _Notices extends StatelessWidget {
  const _Notices();

  @override
  Widget build(BuildContext context) {
    final scope = Caffeine.of(context);
    return Column(
      children: [
        const UpdateNotice(),
        const ChangeNotices(),
        const WaitingNotice(),
        if (context.state(settled) case final address?)
          Notice(
            message:
                "Your server is now reached at ${address.text}, where your "
                "links open.",
            onForgotten: () => settledForgotten(scope),
          ),
        if (context.state(renewing) == Standing.behind)
          const Notice(message: Standing.behindReason),
        if (context.state(exchange).failure case final String reason)
          Notice(
            message: reason,
            tone: NoticeTone.wrong,
            onForgotten: () => exchangeForgotten(scope),
          ),
        const TransferNotice(),
      ],
    );
  }
}
