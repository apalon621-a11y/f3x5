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

class $CalculationHistoryTable extends CalculationHistory
    with TableInfo<$CalculationHistoryTable, CalculationHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CalculationHistoryTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _expressionMeta = const VerificationMeta(
    'expression',
  );
  @override
  late final GeneratedColumn<String> expression = GeneratedColumn<String>(
    'expression',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resultMeta = const VerificationMeta('result');
  @override
  late final GeneratedColumn<String> result = GeneratedColumn<String>(
    'result',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, expression, result, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'calculation_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<CalculationHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('expression')) {
      context.handle(
        _expressionMeta,
        expression.isAcceptableOrUnknown(data['expression']!, _expressionMeta),
      );
    } else if (isInserting) {
      context.missing(_expressionMeta);
    }
    if (data.containsKey('result')) {
      context.handle(
        _resultMeta,
        result.isAcceptableOrUnknown(data['result']!, _resultMeta),
      );
    } else if (isInserting) {
      context.missing(_resultMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CalculationHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CalculationHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      expression: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expression'],
      )!,
      result: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CalculationHistoryTable createAlias(String alias) {
    return $CalculationHistoryTable(attachedDatabase, alias);
  }
}

class CalculationHistoryData extends DataClass
    implements Insertable<CalculationHistoryData> {
  final int id;
  final String expression;
  final String result;
  final DateTime createdAt;
  const CalculationHistoryData({
    required this.id,
    required this.expression,
    required this.result,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['expression'] = Variable<String>(expression);
    map['result'] = Variable<String>(result);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CalculationHistoryCompanion toCompanion(bool nullToAbsent) {
    return CalculationHistoryCompanion(
      id: Value(id),
      expression: Value(expression),
      result: Value(result),
      createdAt: Value(createdAt),
    );
  }

  factory CalculationHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CalculationHistoryData(
      id: serializer.fromJson<int>(json['id']),
      expression: serializer.fromJson<String>(json['expression']),
      result: serializer.fromJson<String>(json['result']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'expression': serializer.toJson<String>(expression),
      'result': serializer.toJson<String>(result),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CalculationHistoryData copyWith({
    int? id,
    String? expression,
    String? result,
    DateTime? createdAt,
  }) => CalculationHistoryData(
    id: id ?? this.id,
    expression: expression ?? this.expression,
    result: result ?? this.result,
    createdAt: createdAt ?? this.createdAt,
  );
  CalculationHistoryData copyWithCompanion(CalculationHistoryCompanion data) {
    return CalculationHistoryData(
      id: data.id.present ? data.id.value : this.id,
      expression: data.expression.present
          ? data.expression.value
          : this.expression,
      result: data.result.present ? data.result.value : this.result,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CalculationHistoryData(')
          ..write('id: $id, ')
          ..write('expression: $expression, ')
          ..write('result: $result, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, expression, result, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CalculationHistoryData &&
          other.id == this.id &&
          other.expression == this.expression &&
          other.result == this.result &&
          other.createdAt == this.createdAt);
}

class CalculationHistoryCompanion
    extends UpdateCompanion<CalculationHistoryData> {
  final Value<int> id;
  final Value<String> expression;
  final Value<String> result;
  final Value<DateTime> createdAt;
  const CalculationHistoryCompanion({
    this.id = const Value.absent(),
    this.expression = const Value.absent(),
    this.result = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CalculationHistoryCompanion.insert({
    this.id = const Value.absent(),
    required String expression,
    required String result,
    this.createdAt = const Value.absent(),
  }) : expression = Value(expression),
       result = Value(result);
  static Insertable<CalculationHistoryData> custom({
    Expression<int>? id,
    Expression<String>? expression,
    Expression<String>? result,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (expression != null) 'expression': expression,
      if (result != null) 'result': result,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CalculationHistoryCompanion copyWith({
    Value<int>? id,
    Value<String>? expression,
    Value<String>? result,
    Value<DateTime>? createdAt,
  }) {
    return CalculationHistoryCompanion(
      id: id ?? this.id,
      expression: expression ?? this.expression,
      result: result ?? this.result,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (expression.present) {
      map['expression'] = Variable<String>(expression.value);
    }
    if (result.present) {
      map['result'] = Variable<String>(result.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CalculationHistoryCompanion(')
          ..write('id: $id, ')
          ..write('expression: $expression, ')
          ..write('result: $result, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $NoteModelTable noteModel = $NoteModelTable(this);
  late final $CalculationHistoryTable calculationHistory =
      $CalculationHistoryTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    noteModel,
    calculationHistory,
  ];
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
typedef $$CalculationHistoryTableCreateCompanionBuilder =
    CalculationHistoryCompanion Function({
      Value<int> id,
      required String expression,
      required String result,
      Value<DateTime> createdAt,
    });
typedef $$CalculationHistoryTableUpdateCompanionBuilder =
    CalculationHistoryCompanion Function({
      Value<int> id,
      Value<String> expression,
      Value<String> result,
      Value<DateTime> createdAt,
    });

class $$CalculationHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $CalculationHistoryTable> {
  $$CalculationHistoryTableFilterComposer({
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

  ColumnFilters<String> get expression => $composableBuilder(
    column: $table.expression,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CalculationHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $CalculationHistoryTable> {
  $$CalculationHistoryTableOrderingComposer({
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

  ColumnOrderings<String> get expression => $composableBuilder(
    column: $table.expression,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CalculationHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $CalculationHistoryTable> {
  $$CalculationHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get expression => $composableBuilder(
    column: $table.expression,
    builder: (column) => column,
  );

  GeneratedColumn<String> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CalculationHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CalculationHistoryTable,
          CalculationHistoryData,
          $$CalculationHistoryTableFilterComposer,
          $$CalculationHistoryTableOrderingComposer,
          $$CalculationHistoryTableAnnotationComposer,
          $$CalculationHistoryTableCreateCompanionBuilder,
          $$CalculationHistoryTableUpdateCompanionBuilder,
          (
            CalculationHistoryData,
            BaseReferences<
              _$AppDatabase,
              $CalculationHistoryTable,
              CalculationHistoryData
            >,
          ),
          CalculationHistoryData,
          PrefetchHooks Function()
        > {
  $$CalculationHistoryTableTableManager(
    _$AppDatabase db,
    $CalculationHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CalculationHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CalculationHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CalculationHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> expression = const Value.absent(),
                Value<String> result = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CalculationHistoryCompanion(
                id: id,
                expression: expression,
                result: result,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String expression,
                required String result,
                Value<DateTime> createdAt = const Value.absent(),
              }) => CalculationHistoryCompanion.insert(
                id: id,
                expression: expression,
                result: result,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CalculationHistoryTable, CalculationHistoryData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $CalculationHistoryTable,
                    CalculationHistoryData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CalculationHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CalculationHistoryTable,
      CalculationHistoryData,
      $$CalculationHistoryTableFilterComposer,
      $$CalculationHistoryTableOrderingComposer,
      $$CalculationHistoryTableAnnotationComposer,
      $$CalculationHistoryTableCreateCompanionBuilder,
      $$CalculationHistoryTableUpdateCompanionBuilder,
      (
        CalculationHistoryData,
        BaseReferences<
          _$AppDatabase,
          $CalculationHistoryTable,
          CalculationHistoryData
        >,
      ),
      CalculationHistoryData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$NoteModelTableTableManager get noteModel =>
      $$NoteModelTableTableManager(_db, _db.noteModel);
  $$CalculationHistoryTableTableManager get calculationHistory =>
      $$CalculationHistoryTableTableManager(_db, _db.calculationHistory);
}
