import "dart:async";

import "package:ownsecret/gen/ownsecret/v1/common.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/device.pb.dart";
import "package:ownsecret/gen/ownsecret/v1/sync.pb.dart";

import "held.dart";
import "world.dart";

extension WorldTelling on World {
  void tell(FakeAccount account, WatchResponse change) {
    for (final device in account.devices.values) {
      for (final watching in device.watchers.toList()) {
        if (!watching.isClosed) {
          watching.add(change);
        }
      }
    }
  }

  void tellAt(String email, WatchResponse change) {
    final account = byEmail(email);
    if (account != null) {
      tell(account, change);
    }
  }

  void tellDevices(FakeAccount account) => tell(
    account,
    WatchResponse(
      change: .devicesWritten(
        DevicesWritten(
          devices: account.devices.values.map((device) => device.told),
        ),
      ),
    ),
  );

  void endJoin(FakeAccount account, FakeJoin join, JoinOutcome outcome) {
    final held = account.joins[join.id] ?? join;
    if (held.over) {
      return;
    }
    account.joins[held.id] = held.ended();
    held.controller.add(
      WatchJoinResponse(event: .ended(JoinEnded(outcome: outcome))),
    );
    unawaited(held.close());
    tell(
      account,
      WatchResponse(change: .joinOver(JoinOver(joinRequestId: held.id))),
    );
  }

  void expireJoins() {
    for (final account in accounts.values) {
      for (final join in account.joins.values.toList().where(
        (one) => !one.over,
      )) {
        endJoin(account, join, JoinOutcome.JOIN_OUTCOME_EXPIRED);
      }
    }
  }

  void tellEntry(Owned held) {
    final row = entries[held];
    if (row == null) {
      return;
    }
    tellAt(
      held.$1,
      WatchResponse(
        change: .entryWritten(EntryWritten(entry: asOwned(held, row))),
      ),
    );
    for (final share in sharedOf(held).entries) {
      if (share.value.accepted) {
        tellShared(held, share.key, share.value);
      }
    }
  }

  void tellShared(Owned held, String email, FakeShare share) => tellAt(
    email,
    WatchResponse(
      change: .entryWritten(EntryWritten(entry: asShared(held, share))),
    ),
  );

  void tellGone(String email, String entryId, {required bool shared}) => tellAt(
    email,
    WatchResponse(
      change: .entryGone(EntryGone(entryId: entryId, shared: shared)),
    ),
  );

  void tellShares(Owned held) => tellAt(
    held.$1,
    WatchResponse(
      change: .sharesWritten(
        SharesWritten(
          entryId: held.$2,
          recipients: recipientsOf(held),
          links: linksOf(held),
        ),
      ),
    ),
  );
}
