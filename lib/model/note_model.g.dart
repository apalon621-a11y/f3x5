// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_model.dart';

// ignore_for_file: type=lint
class $NoteModelTable extends NoteModel
    with TableInfo<$NoteModelTable, NoteModelData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NoteModelTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'note_model';
  @override
  VerificationContext validateIntegrity(
    Insertable<NoteModelData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NoteModelData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NoteModelData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
    );
  }

  @override
  $NoteModelTable createAlias(String alias) {
    return $NoteModelTable(attachedDatabase, alias);
  }
}

class NoteModelData extends DataClass implements Insertable<NoteModelData> {
  final int id;
  final String title;
  final String? description;
  const NoteModelData({
    required this.id,
    required this.title,
    this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  NoteModelCompanion toCompanion(bool nullToAbsent) {
    return NoteModelCompanion(
      id: Value(id),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory NoteModelData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NoteModelData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
    };
  }

  NoteModelData copyWith({
    int? id,
    String? title,
    Value<String?> description = const Value.absent(),
  }) => NoteModelData(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
  );
  NoteModelData copyWithCompanion(NoteModelCompanion data) {
    return NoteModelData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NoteModelData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NoteModelData &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description);
}

class NoteModelCompanion extends UpdateCompanion<NoteModelData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> description;
  const NoteModelCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
  });
  NoteModelCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
  }) : title = Value(title);
  static Insertable<NoteModelData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
    });
  }

  NoteModelCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String?>? description,
  }) {
    return NoteModelCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NoteModelCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $NoteModelTable noteModel = $NoteModelTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [noteModel];
}

typedef $$NoteModelTableCreateCompanionBuilder = NoteModelCompanion Function({
  Value<int> id,
  required String title,
  Value<String?> description,
});
typedef $$NoteModelTableUpdateCompanionBuilder = NoteModelCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String?> description,
});

class $$NoteModelTableFilterComposer
    extends Composer<_$AppDatabase, $NoteModelTable> {
  $$NoteModelTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NoteModelTableOrderingComposer
    extends Composer<_$AppDatabase, $NoteModelTable> {
  $$NoteModelTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NoteModelTableAnnotationComposer
    extends Composer<_$AppDatabase, $NoteModelTable> {
  $$NoteModelTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$NoteModelTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NoteModelTable,
          NoteModelData,
          $$NoteModelTableFilterComposer,
          $$NoteModelTableOrderingComposer,
          $$NoteModelTableAnnotationComposer,
          $$NoteModelTableCreateCompanionBuilder,
          $$NoteModelTableUpdateCompanionBuilder,
          (
            NoteModelData,
            BaseReferences<_$AppDatabase, $NoteModelTable, NoteModelData>,
          ),
          NoteModelData,
          PrefetchHooks Function()
        > {
  $$NoteModelTableTableManager(_$AppDatabase db, $NoteModelTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NoteModelTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NoteModelTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NoteModelTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
              }) => NoteModelCompanion(
                id: id,
                title: title,
                description: description,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String?> description = const Value.absent(),
              }) => NoteModelCompanion.insert(
                id: id,
                title: title,
                description: description,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NoteModelTable, NoteModelData>(table),
                  BaseReferences<_$AppDatabase, $NoteModelTable, NoteModelData>(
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

typedef $$NoteModelTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NoteModelTable,
      NoteModelData,
      $$NoteModelTableFilterComposer,
      $$NoteModelTableOrderingComposer,
      $$NoteModelTableAnnotationComposer,
      $$NoteModelTableCreateCompanionBuilder,
      $$NoteModelTableUpdateCompanionBuilder,
      (
        NoteModelData,
        BaseReferences<_$AppDatabase, $NoteModelTable, NoteModelData>,
      ),
      NoteModelData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$NoteModelTableTableManager get noteModel =>
      $$NoteModelTableTableManager(_db, _db.noteModel);
}
