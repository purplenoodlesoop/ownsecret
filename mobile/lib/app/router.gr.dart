// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'router.dart';

/// generated route for
/// [DeletedScreen]
class DeletedRoute extends PageRouteInfo<void> {
  const DeletedRoute({List<PageRouteInfo>? children})
    : super(DeletedRoute.name, initialChildren: children);

  static const String name = 'DeletedRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DeletedScreen();
    },
  );
}

/// generated route for
/// [DevicesScreen]
class DevicesRoute extends PageRouteInfo<void> {
  const DevicesRoute({List<PageRouteInfo>? children})
    : super(DevicesRoute.name, initialChildren: children);

  static const String name = 'DevicesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DevicesScreen();
    },
  );
}

/// generated route for
/// [EntryScreen]
class EntryRoute extends PageRouteInfo<EntryRouteArgs> {
  EntryRoute({
    Key? key,
    required String entryId,
    bool shared = false,
    String? kind,
    List<PageRouteInfo>? children,
  }) : super(
         EntryRoute.name,
         args: EntryRouteArgs(
           key: key,
           entryId: entryId,
           shared: shared,
           kind: kind,
         ),
         rawPathParams: {'entryId': entryId},
         rawQueryParams: {'shared': shared, 'kind': kind},
         initialChildren: children,
       );

  static const String name = 'EntryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<EntryRouteArgs>(
        orElse: () => EntryRouteArgs(
          entryId: pathParams.getString('entryId'),
          shared: queryParams.getBool('shared', false),
          kind: queryParams.optString('kind'),
        ),
      );
      return EntryScreen(
        key: args.key,
        entryId: args.entryId,
        shared: args.shared,
        kind: args.kind,
      );
    },
  );
}

class EntryRouteArgs {
  const EntryRouteArgs({
    this.key,
    required this.entryId,
    this.shared = false,
    this.kind,
  });

  final Key? key;

  final String entryId;

  final bool shared;

  final String? kind;

  @override
  String toString() {
    return 'EntryRouteArgs{key: $key, entryId: $entryId, shared: $shared, kind: $kind}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EntryRouteArgs) return false;
    return key == other.key &&
        entryId == other.entryId &&
        shared == other.shared &&
        kind == other.kind;
  }

  @override
  int get hashCode =>
      key.hashCode ^ entryId.hashCode ^ shared.hashCode ^ kind.hashCode;
}

/// generated route for
/// [FillingScreen]
class FillingRoute extends PageRouteInfo<void> {
  const FillingRoute({List<PageRouteInfo>? children})
    : super(FillingRoute.name, initialChildren: children);

  static const String name = 'FillingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FillingScreen();
    },
  );
}

/// generated route for
/// [HistoryScreen]
class HistoryRoute extends PageRouteInfo<HistoryRouteArgs> {
  HistoryRoute({
    Key? key,
    required String entryId,
    List<PageRouteInfo>? children,
  }) : super(
         HistoryRoute.name,
         args: HistoryRouteArgs(key: key, entryId: entryId),
         rawPathParams: {'entryId': entryId},
         initialChildren: children,
       );

  static const String name = 'HistoryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<HistoryRouteArgs>(
        orElse: () =>
            HistoryRouteArgs(entryId: pathParams.getString('entryId')),
      );
      return HistoryScreen(key: args.key, entryId: args.entryId);
    },
  );
}

class HistoryRouteArgs {
  const HistoryRouteArgs({this.key, required this.entryId});

  final Key? key;

  final String entryId;

  @override
  String toString() {
    return 'HistoryRouteArgs{key: $key, entryId: $entryId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HistoryRouteArgs) return false;
    return key == other.key && entryId == other.entryId;
  }

  @override
  int get hashCode => key.hashCode ^ entryId.hashCode;
}

/// generated route for
/// [KindScreen]
class KindRoute extends PageRouteInfo<void> {
  const KindRoute({List<PageRouteInfo>? children})
    : super(KindRoute.name, initialChildren: children);

  static const String name = 'KindRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const KindScreen();
    },
  );
}

/// generated route for
/// [PhraseCheckScreen]
class PhraseCheckRoute extends PageRouteInfo<void> {
  const PhraseCheckRoute({List<PageRouteInfo>? children})
    : super(PhraseCheckRoute.name, initialChildren: children);

  static const String name = 'PhraseCheckRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PhraseCheckScreen();
    },
  );
}

/// generated route for
/// [RootScreen]
class RootRoute extends PageRouteInfo<void> {
  const RootRoute({List<PageRouteInfo>? children})
    : super(RootRoute.name, initialChildren: children);

  static const String name = 'RootRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RootScreen();
    },
  );
}

/// generated route for
/// [ServerScreen]
class ServerRoute extends PageRouteInfo<void> {
  const ServerRoute({List<PageRouteInfo>? children})
    : super(ServerRoute.name, initialChildren: children);

  static const String name = 'ServerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ServerScreen();
    },
  );
}

/// generated route for
/// [SharesScreen]
class SharesRoute extends PageRouteInfo<SharesRouteArgs> {
  SharesRoute({
    Key? key,
    required String entryId,
    List<PageRouteInfo>? children,
  }) : super(
         SharesRoute.name,
         args: SharesRouteArgs(key: key, entryId: entryId),
         rawPathParams: {'entryId': entryId},
         initialChildren: children,
       );

  static const String name = 'SharesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<SharesRouteArgs>(
        orElse: () => SharesRouteArgs(entryId: pathParams.getString('entryId')),
      );
      return SharesScreen(key: args.key, entryId: args.entryId);
    },
  );
}

class SharesRouteArgs {
  const SharesRouteArgs({this.key, required this.entryId});

  final Key? key;

  final String entryId;

  @override
  String toString() {
    return 'SharesRouteArgs{key: $key, entryId: $entryId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SharesRouteArgs) return false;
    return key == other.key && entryId == other.entryId;
  }

  @override
  int get hashCode => key.hashCode ^ entryId.hashCode;
}

/// generated route for
/// [VersionScreen]
class VersionRoute extends PageRouteInfo<VersionRouteArgs> {
  VersionRoute({
    Key? key,
    required String entryId,
    required int version,
    bool deleted = false,
    List<PageRouteInfo>? children,
  }) : super(
         VersionRoute.name,
         args: VersionRouteArgs(
           key: key,
           entryId: entryId,
           version: version,
           deleted: deleted,
         ),
         rawPathParams: {'entryId': entryId, 'version': version},
         rawQueryParams: {'deleted': deleted},
         initialChildren: children,
       );

  static const String name = 'VersionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final queryParams = data.queryParams;
      final args = data.argsAs<VersionRouteArgs>(
        orElse: () => VersionRouteArgs(
          entryId: pathParams.getString('entryId'),
          version: pathParams.getInt('version'),
          deleted: queryParams.getBool('deleted', false),
        ),
      );
      return VersionScreen(
        key: args.key,
        entryId: args.entryId,
        version: args.version,
        deleted: args.deleted,
      );
    },
  );
}

class VersionRouteArgs {
  const VersionRouteArgs({
    this.key,
    required this.entryId,
    required this.version,
    this.deleted = false,
  });

  final Key? key;

  final String entryId;

  final int version;

  final bool deleted;

  @override
  String toString() {
    return 'VersionRouteArgs{key: $key, entryId: $entryId, version: $version, deleted: $deleted}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! VersionRouteArgs) return false;
    return key == other.key &&
        entryId == other.entryId &&
        version == other.version &&
        deleted == other.deleted;
  }

  @override
  int get hashCode =>
      key.hashCode ^ entryId.hashCode ^ version.hashCode ^ deleted.hashCode;
}

/// generated route for
/// [YouScreen]
class YouRoute extends PageRouteInfo<void> {
  const YouRoute({List<PageRouteInfo>? children})
    : super(YouRoute.name, initialChildren: children);

  static const String name = 'YouRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const YouScreen();
    },
  );
}
