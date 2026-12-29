// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kept_database.dart';

// ignore_for_file: type=lint
class KeptLists extends Table with TableInfo<KeptLists, KeptList> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  KeptLists(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (id = 1)',
  );
  @override
  List<GeneratedColumn> get $columns => [id];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kept_lists';
  @override
  VerificationContext validateIntegrity(
    Insertable<KeptList> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KeptList map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KeptList(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
    );
  }

  @override
  KeptLists createAlias(String alias) {
    return KeptLists(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class KeptList extends DataClass implements Insertable<KeptList> {
  final int id;
  const KeptList({required this.id});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    return map;
  }

  KeptListsCompanion toCompanion(bool nullToAbsent) {
    return KeptListsCompanion(id: Value(id));
  }

  factory KeptList.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KeptList(id: serializer.fromJson<int>(json['id']));
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'id': serializer.toJson<int>(id)};
  }

  KeptList copyWith({int? id}) => KeptList(id: id ?? this.id);
  KeptList copyWithCompanion(KeptListsCompanion data) {
    return KeptList(id: data.id.present ? data.id.value : this.id);
  }

  @override
  String toString() {
    return (StringBuffer('KeptList(')
          ..write('id: $id')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => id.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is KeptList && other.id == this.id);
}

class KeptListsCompanion extends UpdateCompanion<KeptList> {
  final Value<int> id;
  const KeptListsCompanion({this.id = const Value.absent()});
  KeptListsCompanion.insert({this.id = const Value.absent()});
  static Insertable<KeptList> custom({Expression<int>? id}) {
    return RawValuesInsertable({if (id != null) 'id': id});
  }

  KeptListsCompanion copyWith({Value<int>? id}) {
    return KeptListsCompanion(id: id ?? this.id);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KeptListsCompanion(')
          ..write('id: $id')
          ..write(')'))
        .toString();
  }
}

class KeptEntries extends Table with TableInfo<KeptEntries, KeptEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  KeptEntries(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _sealedMeta = const VerificationMeta('sealed');
  late final GeneratedColumn<Uint8List> sealed = GeneratedColumn<Uint8List>(
    'sealed',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [position, sealed];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kept_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<KeptEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('sealed')) {
      context.handle(
        _sealedMeta,
        sealed.isAcceptableOrUnknown(data['sealed']!, _sealedMeta),
      );
    } else if (isInserting) {
      context.missing(_sealedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {position};
  @override
  KeptEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KeptEntry(
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      sealed: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}sealed'],
      )!,
    );
  }

  @override
  KeptEntries createAlias(String alias) {
    return KeptEntries(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class KeptEntry extends DataClass implements Insertable<KeptEntry> {
  final int position;
  final Uint8List sealed;
  const KeptEntry({required this.position, required this.sealed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['position'] = Variable<int>(position);
    map['sealed'] = Variable<Uint8List>(sealed);
    return map;
  }

  KeptEntriesCompanion toCompanion(bool nullToAbsent) {
    return KeptEntriesCompanion(
      position: Value(position),
      sealed: Value(sealed),
    );
  }

  factory KeptEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KeptEntry(
      position: serializer.fromJson<int>(json['position']),
      sealed: serializer.fromJson<Uint8List>(json['sealed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'position': serializer.toJson<int>(position),
      'sealed': serializer.toJson<Uint8List>(sealed),
    };
  }

  KeptEntry copyWith({int? position, Uint8List? sealed}) => KeptEntry(
    position: position ?? this.position,
    sealed: sealed ?? this.sealed,
  );
  KeptEntry copyWithCompanion(KeptEntriesCompanion data) {
    return KeptEntry(
      position: data.position.present ? data.position.value : this.position,
      sealed: data.sealed.present ? data.sealed.value : this.sealed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KeptEntry(')
          ..write('position: $position, ')
          ..write('sealed: $sealed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(position, $driftBlobEquality.hash(sealed));
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KeptEntry &&
          other.position == this.position &&
          $driftBlobEquality.equals(other.sealed, this.sealed));
}

class KeptEntriesCompanion extends UpdateCompanion<KeptEntry> {
  final Value<int> position;
  final Value<Uint8List> sealed;
  const KeptEntriesCompanion({
    this.position = const Value.absent(),
    this.sealed = const Value.absent(),
  });
  KeptEntriesCompanion.insert({
    this.position = const Value.absent(),
    required Uint8List sealed,
  }) : sealed = Value(sealed);
  static Insertable<KeptEntry> custom({
    Expression<int>? position,
    Expression<Uint8List>? sealed,
  }) {
    return RawValuesInsertable({
      if (position != null) 'position': position,
      if (sealed != null) 'sealed': sealed,
    });
  }

  KeptEntriesCompanion copyWith({
    Value<int>? position,
    Value<Uint8List>? sealed,
  }) {
    return KeptEntriesCompanion(
      position: position ?? this.position,
      sealed: sealed ?? this.sealed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (sealed.present) {
      map['sealed'] = Variable<Uint8List>(sealed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KeptEntriesCompanion(')
          ..write('position: $position, ')
          ..write('sealed: $sealed')
          ..write(')'))
        .toString();
  }
}

class KeptInvitations extends Table
    with TableInfo<KeptInvitations, KeptInvitation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  KeptInvitations(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _sealedMeta = const VerificationMeta('sealed');
  late final GeneratedColumn<Uint8List> sealed = GeneratedColumn<Uint8List>(
    'sealed',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [position, sealed];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kept_invitations';
  @override
  VerificationContext validateIntegrity(
    Insertable<KeptInvitation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('sealed')) {
      context.handle(
        _sealedMeta,
        sealed.isAcceptableOrUnknown(data['sealed']!, _sealedMeta),
      );
    } else if (isInserting) {
      context.missing(_sealedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {position};
  @override
  KeptInvitation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KeptInvitation(
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      sealed: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}sealed'],
      )!,
    );
  }

  @override
  KeptInvitations createAlias(String alias) {
    return KeptInvitations(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class KeptInvitation extends DataClass implements Insertable<KeptInvitation> {
  final int position;
  final Uint8List sealed;
  const KeptInvitation({required this.position, required this.sealed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['position'] = Variable<int>(position);
    map['sealed'] = Variable<Uint8List>(sealed);
    return map;
  }

  KeptInvitationsCompanion toCompanion(bool nullToAbsent) {
    return KeptInvitationsCompanion(
      position: Value(position),
      sealed: Value(sealed),
    );
  }

  factory KeptInvitation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KeptInvitation(
      position: serializer.fromJson<int>(json['position']),
      sealed: serializer.fromJson<Uint8List>(json['sealed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'position': serializer.toJson<int>(position),
      'sealed': serializer.toJson<Uint8List>(sealed),
    };
  }

  KeptInvitation copyWith({int? position, Uint8List? sealed}) => KeptInvitation(
    position: position ?? this.position,
    sealed: sealed ?? this.sealed,
  );
  KeptInvitation copyWithCompanion(KeptInvitationsCompanion data) {
    return KeptInvitation(
      position: data.position.present ? data.position.value : this.position,
      sealed: data.sealed.present ? data.sealed.value : this.sealed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KeptInvitation(')
          ..write('position: $position, ')
          ..write('sealed: $sealed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(position, $driftBlobEquality.hash(sealed));
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KeptInvitation &&
          other.position == this.position &&
          $driftBlobEquality.equals(other.sealed, this.sealed));
}

class KeptInvitationsCompanion extends UpdateCompanion<KeptInvitation> {
  final Value<int> position;
  final Value<Uint8List> sealed;
  const KeptInvitationsCompanion({
    this.position = const Value.absent(),
    this.sealed = const Value.absent(),
  });
  KeptInvitationsCompanion.insert({
    this.position = const Value.absent(),
    required Uint8List sealed,
  }) : sealed = Value(sealed);
  static Insertable<KeptInvitation> custom({
    Expression<int>? position,
    Expression<Uint8List>? sealed,
  }) {
    return RawValuesInsertable({
      if (position != null) 'position': position,
      if (sealed != null) 'sealed': sealed,
    });
  }

  KeptInvitationsCompanion copyWith({
    Value<int>? position,
    Value<Uint8List>? sealed,
  }) {
    return KeptInvitationsCompanion(
      position: position ?? this.position,
      sealed: sealed ?? this.sealed,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (sealed.present) {
      map['sealed'] = Variable<Uint8List>(sealed.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KeptInvitationsCompanion(')
          ..write('position: $position, ')
          ..write('sealed: $sealed')
          ..write(')'))
        .toString();
  }
}

abstract class _$KeptDatabase extends GeneratedDatabase {
  _$KeptDatabase(QueryExecutor e) : super(e);
  $KeptDatabaseManager get managers => $KeptDatabaseManager(this);
  late final KeptLists keptLists = KeptLists(this);
  late final KeptEntries keptEntries = KeptEntries(this);
  late final KeptInvitations keptInvitations = KeptInvitations(this);
  Selectable<bool> listKept() {
    return customSelect(
      'SELECT COUNT(*) > 0 AS _c0 FROM kept_lists',
      variables: [],
      readsFrom: {this.keptLists},
    ).map((QueryRow row) => row.read<bool>('_c0'));
  }

  Selectable<Uint8List> sealedEntries() {
    return customSelect(
      'SELECT sealed FROM kept_entries ORDER BY position',
      variables: [],
      readsFrom: {this.keptEntries},
    ).map((QueryRow row) => row.read<Uint8List>('sealed'));
  }

  Selectable<Uint8List> sealedInvitations() {
    return customSelect(
      'SELECT sealed FROM kept_invitations ORDER BY position',
      variables: [],
      readsFrom: {this.keptInvitations},
    ).map((QueryRow row) => row.read<Uint8List>('sealed'));
  }

  Future<int> markKept() {
    return customInsert(
      'INSERT OR REPLACE INTO kept_lists (id) VALUES (1)',
      variables: [],
      updates: {this.keptLists},
    );
  }

  Future<int> keepEntry(int position, Uint8List sealed) {
    return customInsert(
      'INSERT OR REPLACE INTO kept_entries (position, sealed) VALUES (?1, ?2)',
      variables: [Variable<int>(position), Variable<Uint8List>(sealed)],
      updates: {this.keptEntries},
    );
  }

  Future<int> keepInvitation(int position, Uint8List sealed) {
    return customInsert(
      'INSERT OR REPLACE INTO kept_invitations (position, sealed) VALUES (?1, ?2)',
      variables: [Variable<int>(position), Variable<Uint8List>(sealed)],
      updates: {this.keptInvitations},
    );
  }

  Future<int> forgetLists() {
    return customUpdate(
      'DELETE FROM kept_lists',
      variables: [],
      updates: {this.keptLists},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> forgetEntries() {
    return customUpdate(
      'DELETE FROM kept_entries',
      variables: [],
      updates: {this.keptEntries},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> forgetInvitations() {
    return customUpdate(
      'DELETE FROM kept_invitations',
      variables: [],
      updates: {this.keptInvitations},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> forgetEntriesFrom(int count) {
    return customUpdate(
      'DELETE FROM kept_entries WHERE position >= ?1',
      variables: [Variable<int>(count)],
      updates: {this.keptEntries},
      updateKind: UpdateKind.delete,
    );
  }

  Future<int> forgetInvitationsFrom(int count) {
    return customUpdate(
      'DELETE FROM kept_invitations WHERE position >= ?1',
      variables: [Variable<int>(count)],
      updates: {this.keptInvitations},
      updateKind: UpdateKind.delete,
    );
  }

  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    keptLists,
    keptEntries,
    keptInvitations,
  ];
}

typedef $KeptListsCreateCompanionBuilder = KeptListsCompanion Function({
  Value<int> id,
});
typedef $KeptListsUpdateCompanionBuilder = KeptListsCompanion Function({
  Value<int> id,
});

class $KeptListsFilterComposer extends Composer<_$KeptDatabase, KeptLists> {
  $KeptListsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );
}

class $KeptListsOrderingComposer extends Composer<_$KeptDatabase, KeptLists> {
  $KeptListsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );
}

class $KeptListsAnnotationComposer extends Composer<_$KeptDatabase, KeptLists> {
  $KeptListsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);
}

class $KeptListsTableManager
    extends
        RootTableManager<
          _$KeptDatabase,
          KeptLists,
          KeptList,
          $KeptListsFilterComposer,
          $KeptListsOrderingComposer,
          $KeptListsAnnotationComposer,
          $KeptListsCreateCompanionBuilder,
          $KeptListsUpdateCompanionBuilder,
          (KeptList, BaseReferences<_$KeptDatabase, KeptLists, KeptList>),
          KeptList,
          PrefetchHooks Function()
        > {
  $KeptListsTableManager(_$KeptDatabase db, KeptLists table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $KeptListsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $KeptListsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $KeptListsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({Value<int> id = const Value.absent()}) =>
              KeptListsCompanion(id: id),
          createCompanionCallback: ({Value<int> id = const Value.absent()}) =>
              KeptListsCompanion.insert(id: id),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<KeptLists, KeptList>(table),
                  BaseReferences<_$KeptDatabase, KeptLists, KeptList>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $KeptListsProcessedTableManager =
    ProcessedTableManager<
      _$KeptDatabase,
      KeptLists,
      KeptList,
      $KeptListsFilterComposer,
      $KeptListsOrderingComposer,
      $KeptListsAnnotationComposer,
      $KeptListsCreateCompanionBuilder,
      $KeptListsUpdateCompanionBuilder,
      (KeptList, BaseReferences<_$KeptDatabase, KeptLists, KeptList>),
      KeptList,
      PrefetchHooks Function()
    >;
typedef $KeptEntriesCreateCompanionBuilder = KeptEntriesCompanion Function({
  Value<int> position,
  required Uint8List sealed,
});
typedef $KeptEntriesUpdateCompanionBuilder = KeptEntriesCompanion Function({
  Value<int> position,
  Value<Uint8List> sealed,
});

class $KeptEntriesFilterComposer extends Composer<_$KeptDatabase, KeptEntries> {
  $KeptEntriesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get sealed => $composableBuilder(
    column: $table.sealed,
    builder: (column) => ColumnFilters(column),
  );
}

class $KeptEntriesOrderingComposer
    extends Composer<_$KeptDatabase, KeptEntries> {
  $KeptEntriesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get sealed => $composableBuilder(
    column: $table.sealed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $KeptEntriesAnnotationComposer
    extends Composer<_$KeptDatabase, KeptEntries> {
  $KeptEntriesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<Uint8List> get sealed =>
      $composableBuilder(column: $table.sealed, builder: (column) => column);
}

class $KeptEntriesTableManager
    extends
        RootTableManager<
          _$KeptDatabase,
          KeptEntries,
          KeptEntry,
          $KeptEntriesFilterComposer,
          $KeptEntriesOrderingComposer,
          $KeptEntriesAnnotationComposer,
          $KeptEntriesCreateCompanionBuilder,
          $KeptEntriesUpdateCompanionBuilder,
          (KeptEntry, BaseReferences<_$KeptDatabase, KeptEntries, KeptEntry>),
          KeptEntry,
          PrefetchHooks Function()
        > {
  $KeptEntriesTableManager(_$KeptDatabase db, KeptEntries table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $KeptEntriesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $KeptEntriesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $KeptEntriesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> position = const Value.absent(),
            Value<Uint8List> sealed = const Value.absent(),
          }) => KeptEntriesCompanion(position: position, sealed: sealed),
          createCompanionCallback: ({
            Value<int> position = const Value.absent(),
            required Uint8List sealed,
          }) => KeptEntriesCompanion.insert(position: position, sealed: sealed),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<KeptEntries, KeptEntry>(table),
                  BaseReferences<_$KeptDatabase, KeptEntries, KeptEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $KeptEntriesProcessedTableManager =
    ProcessedTableManager<
      _$KeptDatabase,
      KeptEntries,
      KeptEntry,
      $KeptEntriesFilterComposer,
      $KeptEntriesOrderingComposer,
      $KeptEntriesAnnotationComposer,
      $KeptEntriesCreateCompanionBuilder,
      $KeptEntriesUpdateCompanionBuilder,
      (KeptEntry, BaseReferences<_$KeptDatabase, KeptEntries, KeptEntry>),
      KeptEntry,
      PrefetchHooks Function()
    >;
typedef $KeptInvitationsCreateCompanionBuilder =
    KeptInvitationsCompanion Function({
      Value<int> position,
      required Uint8List sealed,
    });
typedef $KeptInvitationsUpdateCompanionBuilder =
    KeptInvitationsCompanion Function({
      Value<int> position,
      Value<Uint8List> sealed,
    });

class $KeptInvitationsFilterComposer
    extends Composer<_$KeptDatabase, KeptInvitations> {
  $KeptInvitationsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get sealed => $composableBuilder(
    column: $table.sealed,
    builder: (column) => ColumnFilters(column),
  );
}

class $KeptInvitationsOrderingComposer
    extends Composer<_$KeptDatabase, KeptInvitations> {
  $KeptInvitationsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get sealed => $composableBuilder(
    column: $table.sealed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $KeptInvitationsAnnotationComposer
    extends Composer<_$KeptDatabase, KeptInvitations> {
  $KeptInvitationsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<Uint8List> get sealed =>
      $composableBuilder(column: $table.sealed, builder: (column) => column);
}

class $KeptInvitationsTableManager
    extends
        RootTableManager<
          _$KeptDatabase,
          KeptInvitations,
          KeptInvitation,
          $KeptInvitationsFilterComposer,
          $KeptInvitationsOrderingComposer,
          $KeptInvitationsAnnotationComposer,
          $KeptInvitationsCreateCompanionBuilder,
          $KeptInvitationsUpdateCompanionBuilder,
          (
            KeptInvitation,
            BaseReferences<_$KeptDatabase, KeptInvitations, KeptInvitation>,
          ),
          KeptInvitation,
          PrefetchHooks Function()
        > {
  $KeptInvitationsTableManager(_$KeptDatabase db, KeptInvitations table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $KeptInvitationsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $KeptInvitationsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $KeptInvitationsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> position = const Value.absent(),
            Value<Uint8List> sealed = const Value.absent(),
          }) => KeptInvitationsCompanion(position: position, sealed: sealed),
          createCompanionCallback:
              ({
                Value<int> position = const Value.absent(),
                required Uint8List sealed,
              }) => KeptInvitationsCompanion.insert(
                position: position,
                sealed: sealed,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<KeptInvitations, KeptInvitation>(table),
                  BaseReferences<
                    _$KeptDatabase,
                    KeptInvitations,
                    KeptInvitation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $KeptInvitationsProcessedTableManager =
    ProcessedTableManager<
      _$KeptDatabase,
      KeptInvitations,
      KeptInvitation,
      $KeptInvitationsFilterComposer,
      $KeptInvitationsOrderingComposer,
      $KeptInvitationsAnnotationComposer,
      $KeptInvitationsCreateCompanionBuilder,
      $KeptInvitationsUpdateCompanionBuilder,
      (
        KeptInvitation,
        BaseReferences<_$KeptDatabase, KeptInvitations, KeptInvitation>,
      ),
      KeptInvitation,
      PrefetchHooks Function()
    >;

class $KeptDatabaseManager {
  final _$KeptDatabase _db;
  $KeptDatabaseManager(this._db);
  $KeptListsTableManager get keptLists =>
      $KeptListsTableManager(_db, _db.keptLists);
  $KeptEntriesTableManager get keptEntries =>
      $KeptEntriesTableManager(_db, _db.keptEntries);
  $KeptInvitationsTableManager get keptInvitations =>
      $KeptInvitationsTableManager(_db, _db.keptInvitations);
}
