import "package:drift/drift.dart";
import "package:drift/wasm.dart";
import "package:ownsecret/entries/store/kept_database.dart";

final class EntryPlace {
  const EntryPlace();

  static const _databaseName = "entries";

  static const _sqlite = String.fromEnvironment(
    "ownsecret.sqlite",
    defaultValue: "sqlite3.wasm",
  );

  static const _worker = String.fromEnvironment(
    "ownsecret.driftWorker",
    defaultValue: "drift_worker.js",
  );

  KeptDatabase kept() => KeptDatabase(
    LazyDatabase(() async {
      final opened = await WasmDatabase.open(
        databaseName: _databaseName,
        sqlite3Uri: Uri.parse(_sqlite),
        driftWorkerUri: Uri.parse(_worker),
      );
      return opened.resolvedExecutor;
    }),
    formerly: const NothingFormerly(),
  );
}
