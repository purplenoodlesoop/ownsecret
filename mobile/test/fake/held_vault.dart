typedef FakeVersion = ({
  List<int> sealedContent,
  List<int> sealedEntryKey,
  int writtenAt,
});

typedef FakeDeletion = ({int version, int listedAt, int deletedAt});

final class FakeEntry {
  const FakeEntry({
    required this.sealedEntryKey,
    required this.listedAt,
    required this.sealedContent,
    required this.updatedAt,
    required this.version,
  });

  final List<int> sealedEntryKey;

  final int listedAt;

  final List<int> sealedContent;

  final int updatedAt;

  final int version;

  FakeEntry revised({
    required List<int> sealedContent,
    required int version,
    required int updatedAt,
  }) => FakeEntry(
    sealedEntryKey: sealedEntryKey,
    listedAt: listedAt,
    sealedContent: sealedContent,
    updatedAt: updatedAt,
    version: version,
  );

  FakeEntry rekeyed(List<int> sealedEntryKey) => FakeEntry(
    sealedEntryKey: sealedEntryKey,
    listedAt: listedAt,
    sealedContent: sealedContent,
    updatedAt: updatedAt,
    version: version,
  );
}

final class FakeShare {
  const FakeShare({
    required this.sealedEntryKey,
    required this.sealedName,
    required this.sharedAt,
    required this.accepted,
    this.commitment = const <int>[],
    this.answer = const <int>[],
    this.opening = const <int>[],
  });

  final List<int> sealedEntryKey;

  final List<int> sealedName;

  final int sharedAt;

  final bool accepted;

  final List<int> commitment;

  final List<int> answer;

  final List<int> opening;

  FakeShare resealed({
    required List<int> sealedEntryKey,
    List<int>? sealedName,
  }) => _with(
    sealedEntryKey: sealedEntryKey,
    sealedName: sealedName ?? this.sealedName,
  );

  FakeShare taken(int at) => FakeShare(
    sealedEntryKey: sealedEntryKey,
    sealedName: sealedName,
    sharedAt: at,
    accepted: true,
    commitment: commitment,
    answer: answer,
    opening: opening,
  );

  FakeShare answered(List<int> answer) => _with(answer: answer);

  FakeShare revealed(List<int> opening) => _with(opening: opening);

  FakeShare _with({
    List<int>? sealedEntryKey,
    List<int>? sealedName,
    List<int>? answer,
    List<int>? opening,
  }) => FakeShare(
    sealedEntryKey: sealedEntryKey ?? this.sealedEntryKey,
    sealedName: sealedName ?? this.sealedName,
    sharedAt: sharedAt,
    accepted: accepted,
    commitment: commitment,
    answer: answer ?? this.answer,
    opening: opening ?? this.opening,
  );
}

final class FakeLink {
  const FakeLink({
    required this.owned,
    required this.sealedEntryKey,
    required this.sealedSecret,
    required this.madeAt,
  });

  final (String, String) owned;

  final List<int> sealedEntryKey;

  final List<int> sealedSecret;

  final int madeAt;

  FakeLink resealed({List<int>? sealedEntryKey, List<int>? sealedSecret}) =>
      FakeLink(
        owned: owned,
        sealedEntryKey: sealedEntryKey ?? this.sealedEntryKey,
        sealedSecret: sealedSecret ?? this.sealedSecret,
        madeAt: madeAt,
      );
}
