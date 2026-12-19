/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

/// Static catalog definition for an earnable sustainability badge.
abstract class BadgeDefinition
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  BadgeDefinition._({
    this.id,
    required this.badgeKey,
    required this.name,
    required this.description,
    required this.criteriaType,
    required this.criteriaThreshold,
    this.criteriaMetadataJson,
    required this.iconKey,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BadgeDefinition({
    int? id,
    required String badgeKey,
    required String name,
    required String description,
    required String criteriaType,
    required int criteriaThreshold,
    String? criteriaMetadataJson,
    required String iconKey,
    required bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _BadgeDefinitionImpl;

  factory BadgeDefinition.fromJson(Map<String, dynamic> jsonSerialization) {
    return BadgeDefinition(
      id: jsonSerialization['id'] as int?,
      badgeKey: jsonSerialization['badgeKey'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      criteriaType: jsonSerialization['criteriaType'] as String,
      criteriaThreshold: jsonSerialization['criteriaThreshold'] as int,
      criteriaMetadataJson:
          jsonSerialization['criteriaMetadataJson'] as String?,
      iconKey: jsonSerialization['iconKey'] as String,
      isActive: _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = BadgeDefinitionTable();

  static const db = BadgeDefinitionRepository._();

  @override
  int? id;

  /// Stable unique key used by award logic and idempotent seeding.
  String badgeKey;

  /// Human-readable badge title.
  String name;

  /// Description explaining how to earn the badge.
  String description;

  /// Criteria rule family (e.g. verified_actions_count, streak_days, points_total, issues_resolved).
  String criteriaType;

  /// Numeric threshold required to earn the badge.
  int criteriaThreshold;

  /// Optional JSON metadata for additional rule parameters.
  String? criteriaMetadataJson;

  /// Semantic icon key mapped by the Flutter client.
  String iconKey;

  /// Whether this badge is currently earnable.
  bool isActive;

  /// Creation timestamp (UTC).
  DateTime createdAt;

  /// Last update timestamp (UTC).
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BadgeDefinition]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BadgeDefinition copyWith({
    int? id,
    String? badgeKey,
    String? name,
    String? description,
    String? criteriaType,
    int? criteriaThreshold,
    String? criteriaMetadataJson,
    String? iconKey,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BadgeDefinition',
      if (id != null) 'id': id,
      'badgeKey': badgeKey,
      'name': name,
      'description': description,
      'criteriaType': criteriaType,
      'criteriaThreshold': criteriaThreshold,
      if (criteriaMetadataJson != null)
        'criteriaMetadataJson': criteriaMetadataJson,
      'iconKey': iconKey,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BadgeDefinition',
      if (id != null) 'id': id,
      'badgeKey': badgeKey,
      'name': name,
      'description': description,
      'criteriaType': criteriaType,
      'criteriaThreshold': criteriaThreshold,
      if (criteriaMetadataJson != null)
        'criteriaMetadataJson': criteriaMetadataJson,
      'iconKey': iconKey,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static BadgeDefinitionInclude include() {
    return BadgeDefinitionInclude._();
  }

  static BadgeDefinitionIncludeList includeList({
    _is.WhereExpressionBuilder<BadgeDefinitionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BadgeDefinitionTable>? orderBy,
    _is.OrderByListBuilder<BadgeDefinitionTable>? orderByList,
    BadgeDefinitionInclude? include,
  }) {
    return BadgeDefinitionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BadgeDefinition.t),
      orderByList: orderByList?.call(BadgeDefinition.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BadgeDefinitionImpl extends BadgeDefinition {
  _BadgeDefinitionImpl({
    int? id,
    required String badgeKey,
    required String name,
    required String description,
    required String criteriaType,
    required int criteriaThreshold,
    String? criteriaMetadataJson,
    required String iconKey,
    required bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         badgeKey: badgeKey,
         name: name,
         description: description,
         criteriaType: criteriaType,
         criteriaThreshold: criteriaThreshold,
         criteriaMetadataJson: criteriaMetadataJson,
         iconKey: iconKey,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [BadgeDefinition]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  BadgeDefinition copyWith({
    Object? id = _Undefined,
    String? badgeKey,
    String? name,
    String? description,
    String? criteriaType,
    int? criteriaThreshold,
    Object? criteriaMetadataJson = _Undefined,
    String? iconKey,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BadgeDefinition(
      id: id is int? ? id : this.id,
      badgeKey: badgeKey ?? this.badgeKey,
      name: name ?? this.name,
      description: description ?? this.description,
      criteriaType: criteriaType ?? this.criteriaType,
      criteriaThreshold: criteriaThreshold ?? this.criteriaThreshold,
      criteriaMetadataJson: criteriaMetadataJson is String?
          ? criteriaMetadataJson
          : this.criteriaMetadataJson,
      iconKey: iconKey ?? this.iconKey,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class BadgeDefinitionUpdateTable extends _is.UpdateTable<BadgeDefinitionTable> {
  BadgeDefinitionUpdateTable(super.table);

  _is.ColumnValue<String, String> badgeKey(String value) => _is.ColumnValue(
    table.badgeKey,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> criteriaType(String value) => _is.ColumnValue(
    table.criteriaType,
    value,
  );

  _is.ColumnValue<int, int> criteriaThreshold(int value) => _is.ColumnValue(
    table.criteriaThreshold,
    value,
  );

  _is.ColumnValue<String, String> criteriaMetadataJson(String? value) =>
      _is.ColumnValue(
        table.criteriaMetadataJson,
        value,
      );

  _is.ColumnValue<String, String> iconKey(String value) => _is.ColumnValue(
    table.iconKey,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class BadgeDefinitionTable extends _is.Table<int?> {
  BadgeDefinitionTable({super.tableRelation})
    : super(tableName: 'badge_definition') {
    updateTable = BadgeDefinitionUpdateTable(this);
    badgeKey = _is.ColumnString(
      'badgeKey',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    criteriaType = _is.ColumnString(
      'criteriaType',
      this,
    );
    criteriaThreshold = _is.ColumnInt(
      'criteriaThreshold',
      this,
    );
    criteriaMetadataJson = _is.ColumnString(
      'criteriaMetadataJson',
      this,
    );
    iconKey = _is.ColumnString(
      'iconKey',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final BadgeDefinitionUpdateTable updateTable;

  /// Stable unique key used by award logic and idempotent seeding.
  late final _is.ColumnString badgeKey;

  /// Human-readable badge title.
  late final _is.ColumnString name;

  /// Description explaining how to earn the badge.
  late final _is.ColumnString description;

  /// Criteria rule family (e.g. verified_actions_count, streak_days, points_total, issues_resolved).
  late final _is.ColumnString criteriaType;

  /// Numeric threshold required to earn the badge.
  late final _is.ColumnInt criteriaThreshold;

  /// Optional JSON metadata for additional rule parameters.
  late final _is.ColumnString criteriaMetadataJson;

  /// Semantic icon key mapped by the Flutter client.
  late final _is.ColumnString iconKey;

  /// Whether this badge is currently earnable.
  late final _is.ColumnBool isActive;

  /// Creation timestamp (UTC).
  late final _is.ColumnDateTime createdAt;

  /// Last update timestamp (UTC).
  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    badgeKey,
    name,
    description,
    criteriaType,
    criteriaThreshold,
    criteriaMetadataJson,
    iconKey,
    isActive,
    createdAt,
    updatedAt,
  ];
}

class BadgeDefinitionInclude extends _is.IncludeObject {
  BadgeDefinitionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => BadgeDefinition.t;
}

class BadgeDefinitionIncludeList extends _is.IncludeList {
  BadgeDefinitionIncludeList._({
    _is.WhereExpressionBuilder<BadgeDefinitionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BadgeDefinition.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BadgeDefinition.t;
}

class BadgeDefinitionRepository {
  const BadgeDefinitionRepository._();

  /// Returns a list of [BadgeDefinition]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<BadgeDefinition>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BadgeDefinitionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BadgeDefinitionTable>? orderBy,
    _is.OrderByListBuilder<BadgeDefinitionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BadgeDefinition>(
      where: where?.call(BadgeDefinition.t),
      orderBy: orderBy?.call(BadgeDefinition.t),
      orderByList: orderByList?.call(BadgeDefinition.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BadgeDefinition]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `BadgeDefinition.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<BadgeDefinition>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BadgeDefinitionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BadgeDefinitionTable>? orderBy,
    _is.OrderByListBuilder<BadgeDefinitionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BadgeDefinition>(
      where: where?.call(BadgeDefinition.t),
      orderBy: orderBy?.call(BadgeDefinition.t),
      orderByList: orderByList?.call(BadgeDefinition.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BadgeDefinition] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<BadgeDefinition?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BadgeDefinitionTable>? where,
    int? offset,
    _is.OrderByBuilder<BadgeDefinitionTable>? orderBy,
    _is.OrderByListBuilder<BadgeDefinitionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BadgeDefinition>(
      where: where?.call(BadgeDefinition.t),
      orderBy: orderBy?.call(BadgeDefinition.t),
      orderByList: orderByList?.call(BadgeDefinition.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BadgeDefinition] by its [id] or null if no such row exists.
  Future<BadgeDefinition?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BadgeDefinition>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BadgeDefinition]s in the list and returns the inserted rows.
  ///
  /// The returned [BadgeDefinition]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BadgeDefinition>> insert(
    _is.DatabaseSession session,
    List<BadgeDefinition> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BadgeDefinition>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BadgeDefinition] and returns the inserted row.
  ///
  /// The returned [BadgeDefinition] will have its `id` field set.
  Future<BadgeDefinition> insertRow(
    _is.DatabaseSession session,
    BadgeDefinition row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BadgeDefinition>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BadgeDefinition]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [BadgeDefinition]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BadgeDefinition>> upsert(
    _is.DatabaseSession session,
    List<BadgeDefinition> rows, {
    required _is.ColumnSelections<BadgeDefinitionTable> conflictColumns,
    _is.ColumnSelections<BadgeDefinitionTable>? updateColumns,
    _is.WhereExpressionBuilder<BadgeDefinitionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BadgeDefinition>(
      rows,
      conflictColumns: conflictColumns(BadgeDefinition.t),
      updateColumns: updateColumns?.call(BadgeDefinition.t),
      updateWhere: updateWhere?.call(BadgeDefinition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BadgeDefinition] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [BadgeDefinition] will have its `id` field set.
  Future<BadgeDefinition?> upsertRow(
    _is.DatabaseSession session,
    BadgeDefinition row, {
    required _is.ColumnSelections<BadgeDefinitionTable> conflictColumns,
    _is.ColumnSelections<BadgeDefinitionTable>? updateColumns,
    _is.WhereExpressionBuilder<BadgeDefinitionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BadgeDefinition>(
      row,
      conflictColumns: conflictColumns(BadgeDefinition.t),
      updateColumns: updateColumns?.call(BadgeDefinition.t),
      updateWhere: updateWhere?.call(BadgeDefinition.t),
      transaction: transaction,
    );
  }

  /// Updates all [BadgeDefinition]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BadgeDefinition>> update(
    _is.DatabaseSession session,
    List<BadgeDefinition> rows, {
    _is.ColumnSelections<BadgeDefinitionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BadgeDefinition>(
      rows,
      columns: columns?.call(BadgeDefinition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BadgeDefinition]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BadgeDefinition> updateRow(
    _is.DatabaseSession session,
    BadgeDefinition row, {
    _is.ColumnSelections<BadgeDefinitionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BadgeDefinition>(
      row,
      columns: columns?.call(BadgeDefinition.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BadgeDefinition] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BadgeDefinition?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BadgeDefinitionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BadgeDefinition>(
      id,
      columnValues: columnValues(BadgeDefinition.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BadgeDefinition]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BadgeDefinition>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BadgeDefinitionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<BadgeDefinitionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BadgeDefinitionTable>? orderBy,
    _is.OrderByListBuilder<BadgeDefinitionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BadgeDefinition>(
      columnValues: columnValues(BadgeDefinition.t.updateTable),
      where: where(BadgeDefinition.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BadgeDefinition.t),
      orderByList: orderByList?.call(BadgeDefinition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BadgeDefinition]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BadgeDefinition>> delete(
    _is.DatabaseSession session,
    List<BadgeDefinition> rows, {
    _is.OrderByBuilder<BadgeDefinitionTable>? orderBy,
    _is.OrderByListBuilder<BadgeDefinitionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BadgeDefinition>(
      rows,
      orderBy: orderBy?.call(BadgeDefinition.t),
      orderByList: orderByList?.call(BadgeDefinition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BadgeDefinition].
  Future<BadgeDefinition> deleteRow(
    _is.DatabaseSession session,
    BadgeDefinition row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BadgeDefinition>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BadgeDefinition>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BadgeDefinitionTable> where,
    _is.OrderByBuilder<BadgeDefinitionTable>? orderBy,
    _is.OrderByListBuilder<BadgeDefinitionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BadgeDefinition>(
      where: where(BadgeDefinition.t),
      orderBy: orderBy?.call(BadgeDefinition.t),
      orderByList: orderByList?.call(BadgeDefinition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BadgeDefinitionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BadgeDefinition>(
      where: where?.call(BadgeDefinition.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BadgeDefinition] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BadgeDefinitionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BadgeDefinition>(
      where: where(BadgeDefinition.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
