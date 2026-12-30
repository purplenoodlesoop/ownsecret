import "package:caffeine/caffeine.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:ownsecret/address/model/server_address.dart";
import "package:ownsecret/app/store/foregrounds.dart";
import "package:ownsecret/app/store/network.dart";
import "package:ownsecret/cipher/model/keys.dart";
import "package:ownsecret/cipher/store/cipher.dart";
import "package:ownsecret/client/model/client.dart";
import "package:ownsecret/client/model/prover.dart";
import "package:ownsecret/client/store/client.dart";
import "package:ownsecret/entries/model/grpc_vault.dart";
import "package:ownsecret/entries/model/vault.dart";
import "package:ownsecret/finishing/store/finishing.dart";
import "package:ownsecret/session/model/account.dart";
import "package:ownsecret/session/model/session.dart";
import "package:ownsecret/session/store/session.dart";

part "connection.freezed.dart";

@freezed
abstract class Connection with _$Connection {
  const factory Connection({
    required Account account,
    required Prover prover,
    required OwnSecretClient dialled,
    required OwnSecretClient client,
    required Vault vault,
  }) = _Connection;

  const Connection._();

  bool serves(ServerAddress server, Prover? provenBy) =>
      server == account.server && provenBy == this.prover;
}

final serverRedialled = Event<OwnSecretClient>();

final serverSought = Event<void>();

final serverDialled = Event<void>();

final connection = Store<Connection?>.accum((ctx) {
  ctx.on(session).queue((held) async* {
    final wanted = held is SessionSignedIn ? held : null;
    if (wanted?.account == ctx.current?.account) {
      return;
    }
    final leaving = ctx.current;
    if (!identical(ctx.read(finishing).lingering?.connection, leaving)) {
      leaving?.dialled.close().ignore();
    }
    yield (_) =>
        wanted == null ? null : ctx._signedIn(wanted.account, wanted.device);
  });
  ctx.on(serverRedialled).queue((lost) async* {
    final held = ctx.current;
    if (held == null || !identical(held.dialled, lost)) {
      return;
    }
    yield (_) => ctx._redialled(held);
    lost.close().ignore();
  });
  ctx.on(serverSought).queue((_) async* {
    final held = ctx.current;
    if (held == null) {
      return;
    }
    yield (_) => ctx._redialled(held);
    held.dialled.close().ignore();
    serverDialled(ctx);
  });
  final changes = ctx.read(network).changed.listen((_) => serverSought(ctx));
  final leaves = ctx.read(foregrounds).left.listen((_) => serverSought(ctx));
  ctx.on(ctx.dispose).parallel((_) async* {
    await changes.cancel();
    await leaves.cancel();
    await ctx.current?.dialled.close();
  });
  final held = ctx.read(session);
  return held is SessionSignedIn
      ? ctx._signedIn(held.account, held.device)
      : null;
});

extension on StoreAcc<Connection?> {
  Connection _signedIn(Account account, DeviceSecrets device) {
    final prover = KeyProver.of(read(cipher), device);
    final (:dialled, :client) = _dialled(account, prover);
    return Connection(
      account: account,
      prover: prover,
      dialled: dialled,
      client: client,
      vault: GrpcVault(latest: () => _latest(account)),
    );
  }

  Connection _redialled(Connection held) {
    final (:dialled, :client) = _dialled(held.account, held.prover);
    return held.copyWith(dialled: dialled, client: client);
  }

  ({OwnSecretClient dialled, OwnSecretClient client}) _dialled(
    Account account,
    Prover prover,
  ) {
    final dialled = read(dialler).dial(account.server);
    return (
      dialled: dialled,
      client: dialled.provenBy(
        prover,
        lost: () => serverRedialled(this, dialled),
      ),
    );
  }

  OwnSecretClient _latest(Account account) =>
      _of(account, current) ??
      _of(account, read(finishing).lingering?.connection) ??
      (throw VaultFailure(VaultProblem.sealed, unheld("that was done")));

  OwnSecretClient? _of(Account account, Connection? held) =>
      held?.account.deviceId == account.deviceId ? held?.client : null;
}

final prover = Store<Prover?>.derive(
  (source) => source.read(connection)?.prover,
);

final vault = Store<Vault?>.derive((source) => source.read(connection)?.vault);
