import "dart:io";

import "package:drift/drift.dart";
import "package:drift/native.dart";
import "package:ownsecret/entries/store/kept_database.dart";
import "package:ownsecret/gen/ownsecret/v1/entry.pb.dart" as pb;
import "package:path_provider/path_provider.dart";

final class EntryPlace {
  const EntryPlace();

  static const _databaseName = "entries.sqlite";

  KeptDatabase kept({
    Future<Directory> Function() directory = getApplicationSupportDirectory,
  }) => KeptDatabase(
    LazyDatabase(() async {
      final file = File("${(await directory()).path}/$_databaseName");
      await file.parent.create(recursive: true);
      return NativeDatabase.createInBackground(file);
    }),
    formerly: SealedFile(directory),
  );

  KeptDatabase inMemory() =>
      KeptDatabase(NativeDatabase.memory(), formerly: const NothingFormerly());
}

final class SealedFile implements FormerlyKept {
  const SealedFile(this._directory);

  static const name = "entries.sealed";

  final Future<Directory> Function() _directory;

  @override
  Future<pb.ListEntriesResponse?> read() async {
    final file = await _file();
    if (!file.existsSync()) {
      return null;
    }
    try {
      return pb.ListEntriesResponse.fromBuffer(await file.readAsBytes());
    } on Object catch (_) {
      return null;
    }
  }

  @override
  Future<void> remove() async {
    final file = await _file();
    if (file.existsSync()) {
      await file.delete();
    }
  }

  Future<File> _file() async => File("${(await _directory()).path}/$name");
}
