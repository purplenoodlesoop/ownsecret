// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'router.dart';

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
    List<PageRouteInfo>? children,
  }) : super(
         EntryRoute.name,
         args: EntryRouteArgs(key: key, entryId: entryId, shared: shared),
         rawPathParams: {'entryId': entryId},
         rawQueryParams: {'shared': shared},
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
        ),
      );
      return EntryScreen(
        key: args.key,
        entryId: args.entryId,
        shared: args.shared,
      );
    },
  );
}

class EntryRouteArgs {
  const EntryRouteArgs({this.key, required this.entryId, this.shared = false});

  final Key? key;

  final String entryId;

  final bool shared;

  @override
  String toString() {
    return 'EntryRouteArgs{key: $key, entryId: $entryId, shared: $shared}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EntryRouteArgs) return false;
    return key == other.key &&
        entryId == other.entryId &&
        shared == other.shared;
  }

  @override
  int get hashCode => key.hashCode ^ entryId.hashCode ^ shared.hashCode;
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
