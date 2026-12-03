// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TrackedProductsTable extends TrackedProducts
    with TableInfo<$TrackedProductsTable, TrackedProductRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrackedProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pantry'),
  );
  static const VerificationMeta _closedAtMeta = const VerificationMeta(
    'closedAt',
  );
  @override
  late final GeneratedColumn<DateTime> closedAt = GeneratedColumn<DateTime>(
    'closed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expiryDateMeta = const VerificationMeta(
    'expiryDate',
  );
  @override
  late final GeneratedColumn<DateTime> expiryDate = GeneratedColumn<DateTime>(
    'expiry_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    name,
    imageUrl,
    status,
    location,
    closedAt,
    expiryDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tracked_products';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrackedProductRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('closed_at')) {
      context.handle(
        _closedAtMeta,
        closedAt.isAcceptableOrUnknown(data['closed_at']!, _closedAtMeta),
      );
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
        _expiryDateMeta,
        expiryDate.isAcceptableOrUnknown(data['expiry_date']!, _expiryDateMeta),
      );
    } else if (isInserting) {
      context.missing(_expiryDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrackedProductRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrackedProductRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      closedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}closed_at'],
      ),
      expiryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expiry_date'],
      )!,
    );
  }

  @override
  $TrackedProductsTable createAlias(String alias) {
    return $TrackedProductsTable(attachedDatabase, alias);
  }
}

class TrackedProductRow extends DataClass
    implements Insertable<TrackedProductRow> {
  final String id;
  final String code;
  final String? name;
  final String? imageUrl;
  final String status;

  /// Où le produit est rangé : fridge, freezer ou pantry.
  final String location;
  final DateTime? closedAt;
  final DateTime expiryDate;
  const TrackedProductRow({
    required this.id,
    required this.code,
    this.name,
    this.imageUrl,
    required this.status,
    required this.location,
    this.closedAt,
    required this.expiryDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['code'] = Variable<String>(code);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['status'] = Variable<String>(status);
    map['location'] = Variable<String>(location);
    if (!nullToAbsent || closedAt != null) {
      map['closed_at'] = Variable<DateTime>(closedAt);
    }
    map['expiry_date'] = Variable<DateTime>(expiryDate);
    return map;
  }

  TrackedProductsCompanion toCompanion(bool nullToAbsent) {
    return TrackedProductsCompanion(
      id: Value(id),
      code: Value(code),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      status: Value(status),
      location: Value(location),
      closedAt: closedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(closedAt),
      expiryDate: Value(expiryDate),
    );
  }

  factory TrackedProductRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrackedProductRow(
      id: serializer.fromJson<String>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String?>(json['name']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      status: serializer.fromJson<String>(json['status']),
      location: serializer.fromJson<String>(json['location']),
      closedAt: serializer.fromJson<DateTime?>(json['closedAt']),
      expiryDate: serializer.fromJson<DateTime>(json['expiryDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String?>(name),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'status': serializer.toJson<String>(status),
      'location': serializer.toJson<String>(location),
      'closedAt': serializer.toJson<DateTime?>(closedAt),
      'expiryDate': serializer.toJson<DateTime>(expiryDate),
    };
  }

  TrackedProductRow copyWith({
    String? id,
    String? code,
    Value<String?> name = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    String? status,
    String? location,
    Value<DateTime?> closedAt = const Value.absent(),
    DateTime? expiryDate,
  }) => TrackedProductRow(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name.present ? name.value : this.name,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    status: status ?? this.status,
    location: location ?? this.location,
    closedAt: closedAt.present ? closedAt.value : this.closedAt,
    expiryDate: expiryDate ?? this.expiryDate,
  );
  TrackedProductRow copyWithCompanion(TrackedProductsCompanion data) {
    return TrackedProductRow(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      status: data.status.present ? data.status.value : this.status,
      location: data.location.present ? data.location.value : this.location,
      closedAt: data.closedAt.present ? data.closedAt.value : this.closedAt,
      expiryDate: data.expiryDate.present
          ? data.expiryDate.value
          : this.expiryDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrackedProductRow(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('status: $status, ')
          ..write('location: $location, ')
          ..write('closedAt: $closedAt, ')
          ..write('expiryDate: $expiryDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    name,
    imageUrl,
    status,
    location,
    closedAt,
    expiryDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrackedProductRow &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.imageUrl == this.imageUrl &&
          other.status == this.status &&
          other.location == this.location &&
          other.closedAt == this.closedAt &&
          other.expiryDate == this.expiryDate);
}

class TrackedProductsCompanion extends UpdateCompanion<TrackedProductRow> {
  final Value<String> id;
  final Value<String> code;
  final Value<String?> name;
  final Value<String?> imageUrl;
  final Value<String> status;
  final Value<String> location;
  final Value<DateTime?> closedAt;
  final Value<DateTime> expiryDate;
  final Value<int> rowid;
  const TrackedProductsCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.status = const Value.absent(),
    this.location = const Value.absent(),
    this.closedAt = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrackedProductsCompanion.insert({
    required String id,
    required String code,
    this.name = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.status = const Value.absent(),
    this.location = const Value.absent(),
    this.closedAt = const Value.absent(),
    required DateTime expiryDate,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       code = Value(code),
       expiryDate = Value(expiryDate);
  static Insertable<TrackedProductRow> custom({
    Expression<String>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? imageUrl,
    Expression<String>? status,
    Expression<String>? location,
    Expression<DateTime>? closedAt,
    Expression<DateTime>? expiryDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (imageUrl != null) 'image_url': imageUrl,
      if (status != null) 'status': status,
      if (location != null) 'location': location,
      if (closedAt != null) 'closed_at': closedAt,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrackedProductsCompanion copyWith({
    Value<String>? id,
    Value<String>? code,
    Value<String?>? name,
    Value<String?>? imageUrl,
    Value<String>? status,
    Value<String>? location,
    Value<DateTime?>? closedAt,
    Value<DateTime>? expiryDate,
    Value<int>? rowid,
  }) {
    return TrackedProductsCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      status: status ?? this.status,
      location: location ?? this.location,
      closedAt: closedAt ?? this.closedAt,
      expiryDate: expiryDate ?? this.expiryDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (closedAt.present) {
      map['closed_at'] = Variable<DateTime>(closedAt.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<DateTime>(expiryDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrackedProductsCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('status: $status, ')
          ..write('location: $location, ')
          ..write('closedAt: $closedAt, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TrackedProductsTable trackedProducts = $TrackedProductsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [trackedProducts];
}

typedef $$TrackedProductsTableCreateCompanionBuilder =
    TrackedProductsCompanion Function({
      required String id,
      required String code,
      Value<String?> name,
      Value<String?> imageUrl,
      Value<String> status,
      Value<String> location,
      Value<DateTime?> closedAt,
      required DateTime expiryDate,
      Value<int> rowid,
    });
typedef $$TrackedProductsTableUpdateCompanionBuilder =
    TrackedProductsCompanion Function({
      Value<String> id,
      Value<String> code,
      Value<String?> name,
      Value<String?> imageUrl,
      Value<String> status,
      Value<String> location,
      Value<DateTime?> closedAt,
      Value<DateTime> expiryDate,
      Value<int> rowid,
    });

class $$TrackedProductsTableFilterComposer
    extends Composer<_$AppDatabase, $TrackedProductsTable> {
  $$TrackedProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get closedAt => $composableBuilder(
    column: $table.closedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TrackedProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrackedProductsTable> {
  $$TrackedProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get closedAt => $composableBuilder(
    column: $table.closedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrackedProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrackedProductsTable> {
  $$TrackedProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<DateTime> get closedAt =>
      $composableBuilder(column: $table.closedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => column,
  );
}

class $$TrackedProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrackedProductsTable,
          TrackedProductRow,
          $$TrackedProductsTableFilterComposer,
          $$TrackedProductsTableOrderingComposer,
          $$TrackedProductsTableAnnotationComposer,
          $$TrackedProductsTableCreateCompanionBuilder,
          $$TrackedProductsTableUpdateCompanionBuilder,
          (
            TrackedProductRow,
            BaseReferences<
              _$AppDatabase,
              $TrackedProductsTable,
              TrackedProductRow
            >,
          ),
          TrackedProductRow,
          PrefetchHooks Function()
        > {
  $$TrackedProductsTableTableManager(
    _$AppDatabase db,
    $TrackedProductsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrackedProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrackedProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrackedProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<DateTime?> closedAt = const Value.absent(),
                Value<DateTime> expiryDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrackedProductsCompanion(
                id: id,
                code: code,
                name: name,
                imageUrl: imageUrl,
                status: status,
                location: location,
                closedAt: closedAt,
                expiryDate: expiryDate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String code,
                Value<String?> name = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<DateTime?> closedAt = const Value.absent(),
                required DateTime expiryDate,
                Value<int> rowid = const Value.absent(),
              }) => TrackedProductsCompanion.insert(
                id: id,
                code: code,
                name: name,
                imageUrl: imageUrl,
                status: status,
                location: location,
                closedAt: closedAt,
                expiryDate: expiryDate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrackedProductsTable, TrackedProductRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TrackedProductsTable,
                    TrackedProductRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TrackedProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrackedProductsTable,
      TrackedProductRow,
      $$TrackedProductsTableFilterComposer,
      $$TrackedProductsTableOrderingComposer,
      $$TrackedProductsTableAnnotationComposer,
      $$TrackedProductsTableCreateCompanionBuilder,
      $$TrackedProductsTableUpdateCompanionBuilder,
      (
        TrackedProductRow,
        BaseReferences<_$AppDatabase, $TrackedProductsTable, TrackedProductRow>,
      ),
      TrackedProductRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TrackedProductsTableTableManager get trackedProducts =>
      $$TrackedProductsTableTableManager(_db, _db.trackedProducts);
}
