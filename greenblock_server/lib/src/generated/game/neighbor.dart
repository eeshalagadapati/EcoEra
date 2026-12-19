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

/// A participating resident in the neighbourhood sustainability game.
abstract class Neighbor
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Neighbor._({
    this.id,
    required this.handle,
    required this.displayName,
    required this.street,
    required this.totalPoints,
    required this.missionsCompleted,
    required this.avatarColorHex,
    required this.joinedAt,
  });

  factory Neighbor({
    int? id,
    required String handle,
    required String displayName,
    required String street,
    required int totalPoints,
    required int missionsCompleted,
    required String avatarColorHex,
    required DateTime joinedAt,
  }) = _NeighborImpl;

  factory Neighbor.fromJson(Map<String, dynamic> jsonSerialization) {
    return Neighbor(
      id: jsonSerialization['id'] as int?,
      handle: jsonSerialization['handle'] as String,
      displayName: jsonSerialization['displayName'] as String,
      street: jsonSerialization['street'] as String,
      totalPoints: jsonSerialization['totalPoints'] as int,
      missionsCompleted: jsonSerialization['missionsCompleted'] as int,
      avatarColorHex: jsonSerialization['avatarColorHex'] as String,
      joinedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
    );
  }

  static final t = NeighborTable();

  static const db = NeighborRepository._();

  @override
  int? id;

  /// Stable unique handle for lookup and seeding.
  String handle;

  /// Display name shown on the leaderboard.
  String displayName;

  /// Street or block label inside the neighbourhood.
  String street;

  /// Authoritative total points saved by the backend.
  int totalPoints;

  /// Total number of completed missions.
  int missionsCompleted;

  /// Hex color string used for the resident avatar badge.
  String avatarColorHex;

  /// When the resident joined the neighbourhood challenge.
  DateTime joinedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Neighbor]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Neighbor copyWith({
    int? id,
    String? handle,
    String? displayName,
    String? street,
    int? totalPoints,
    int? missionsCompleted,
    String? avatarColorHex,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Neighbor',
      if (id != null) 'id': id,
      'handle': handle,
      'displayName': displayName,
      'street': street,
      'totalPoints': totalPoints,
      'missionsCompleted': missionsCompleted,
      'avatarColorHex': avatarColorHex,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Neighbor',
      if (id != null) 'id': id,
      'handle': handle,
      'displayName': displayName,
      'street': street,
      'totalPoints': totalPoints,
      'missionsCompleted': missionsCompleted,
      'avatarColorHex': avatarColorHex,
      'joinedAt': joinedAt.toJson(),
    };
  }

  static NeighborInclude include() {
    return NeighborInclude._();
  }

  static NeighborIncludeList includeList({
    _is.WhereExpressionBuilder<NeighborTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborTable>? orderBy,
    _is.OrderByListBuilder<NeighborTable>? orderByList,
    NeighborInclude? include,
  }) {
    return NeighborIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Neighbor.t),
      orderByList: orderByList?.call(Neighbor.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NeighborImpl extends Neighbor {
  _NeighborImpl({
    int? id,
    required String handle,
    required String displayName,
    required String street,
    required int totalPoints,
    required int missionsCompleted,
    required String avatarColorHex,
    required DateTime joinedAt,
  }) : super._(
         id: id,
         handle: handle,
         displayName: displayName,
         street: street,
         totalPoints: totalPoints,
         missionsCompleted: missionsCompleted,
         avatarColorHex: avatarColorHex,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [Neighbor]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Neighbor copyWith({
    Object? id = _Undefined,
    String? handle,
    String? displayName,
    String? street,
    int? totalPoints,
    int? missionsCompleted,
    String? avatarColorHex,
    DateTime? joinedAt,
  }) {
    return Neighbor(
      id: id is int? ? id : this.id,
      handle: handle ?? this.handle,
      displayName: displayName ?? this.displayName,
      street: street ?? this.street,
      totalPoints: totalPoints ?? this.totalPoints,
      missionsCompleted: missionsCompleted ?? this.missionsCompleted,
      avatarColorHex: avatarColorHex ?? this.avatarColorHex,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}

class NeighborUpdateTable extends _is.UpdateTable<NeighborTable> {
  NeighborUpdateTable(super.table);

  _is.ColumnValue<String, String> handle(String value) => _is.ColumnValue(
    table.handle,
    value,
  );

  _is.ColumnValue<String, String> displayName(String value) => _is.ColumnValue(
    table.displayName,
    value,
  );

  _is.ColumnValue<String, String> street(String value) => _is.ColumnValue(
    table.street,
    value,
  );

  _is.ColumnValue<int, int> totalPoints(int value) => _is.ColumnValue(
    table.totalPoints,
    value,
  );

  _is.ColumnValue<int, int> missionsCompleted(int value) => _is.ColumnValue(
    table.missionsCompleted,
    value,
  );

  _is.ColumnValue<String, String> avatarColorHex(String value) =>
      _is.ColumnValue(
        table.avatarColorHex,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );
}

class NeighborTable extends _is.Table<int?> {
  NeighborTable({super.tableRelation}) : super(tableName: 'neighbor') {
    updateTable = NeighborUpdateTable(this);
    handle = _is.ColumnString(
      'handle',
      this,
    );
    displayName = _is.ColumnString(
      'displayName',
      this,
    );
    street = _is.ColumnString(
      'street',
      this,
    );
    totalPoints = _is.ColumnInt(
      'totalPoints',
      this,
    );
    missionsCompleted = _is.ColumnInt(
      'missionsCompleted',
      this,
    );
    avatarColorHex = _is.ColumnString(
      'avatarColorHex',
      this,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
    );
  }

  late final NeighborUpdateTable updateTable;

  /// Stable unique handle for lookup and seeding.
  late final _is.ColumnString handle;

  /// Display name shown on the leaderboard.
  late final _is.ColumnString displayName;

  /// Street or block label inside the neighbourhood.
  late final _is.ColumnString street;

  /// Authoritative total points saved by the backend.
  late final _is.ColumnInt totalPoints;

  /// Total number of completed missions.
  late final _is.ColumnInt missionsCompleted;

  /// Hex color string used for the resident avatar badge.
  late final _is.ColumnString avatarColorHex;

  /// When the resident joined the neighbourhood challenge.
  late final _is.ColumnDateTime joinedAt;

  @override
  List<_is.Column> get columns => [
    id,
    handle,
    displayName,
    street,
    totalPoints,
    missionsCompleted,
    avatarColorHex,
    joinedAt,
  ];
}

class NeighborInclude extends _is.IncludeObject {
  NeighborInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Neighbor.t;
}

class NeighborIncludeList extends _is.IncludeList {
  NeighborIncludeList._({
    _is.WhereExpressionBuilder<NeighborTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Neighbor.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Neighbor.t;
}

class NeighborRepository {
  const NeighborRepository._();

  /// Returns a list of [Neighbor]s matching the given query parameters.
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
  Future<List<Neighbor>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborTable>? orderBy,
    _is.OrderByListBuilder<NeighborTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Neighbor>(
      where: where?.call(Neighbor.t),
      orderBy: orderBy?.call(Neighbor.t),
      orderByList: orderByList?.call(Neighbor.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Neighbor]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Neighbor.t`.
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
  _ida.Stream<List<Neighbor>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborTable>? orderBy,
    _is.OrderByListBuilder<NeighborTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Neighbor>(
      where: where?.call(Neighbor.t),
      orderBy: orderBy?.call(Neighbor.t),
      orderByList: orderByList?.call(Neighbor.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Neighbor] matching the given query parameters.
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
  Future<Neighbor?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborTable>? where,
    int? offset,
    _is.OrderByBuilder<NeighborTable>? orderBy,
    _is.OrderByListBuilder<NeighborTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Neighbor>(
      where: where?.call(Neighbor.t),
      orderBy: orderBy?.call(Neighbor.t),
      orderByList: orderByList?.call(Neighbor.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Neighbor] by its [id] or null if no such row exists.
  Future<Neighbor?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Neighbor>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Neighbor]s in the list and returns the inserted rows.
  ///
  /// The returned [Neighbor]s will have their `id` fields set.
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
  Future<List<Neighbor>> insert(
    _is.DatabaseSession session,
    List<Neighbor> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Neighbor>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Neighbor] and returns the inserted row.
  ///
  /// The returned [Neighbor] will have its `id` field set.
  Future<Neighbor> insertRow(
    _is.DatabaseSession session,
    Neighbor row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Neighbor>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Neighbor]s in the list and returns the resulting rows.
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
  /// The returned [Neighbor]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Neighbor>> upsert(
    _is.DatabaseSession session,
    List<Neighbor> rows, {
    required _is.ColumnSelections<NeighborTable> conflictColumns,
    _is.ColumnSelections<NeighborTable>? updateColumns,
    _is.WhereExpressionBuilder<NeighborTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Neighbor>(
      rows,
      conflictColumns: conflictColumns(Neighbor.t),
      updateColumns: updateColumns?.call(Neighbor.t),
      updateWhere: updateWhere?.call(Neighbor.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Neighbor] and returns the resulting row.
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
  /// The returned [Neighbor] will have its `id` field set.
  Future<Neighbor?> upsertRow(
    _is.DatabaseSession session,
    Neighbor row, {
    required _is.ColumnSelections<NeighborTable> conflictColumns,
    _is.ColumnSelections<NeighborTable>? updateColumns,
    _is.WhereExpressionBuilder<NeighborTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Neighbor>(
      row,
      conflictColumns: conflictColumns(Neighbor.t),
      updateColumns: updateColumns?.call(Neighbor.t),
      updateWhere: updateWhere?.call(Neighbor.t),
      transaction: transaction,
    );
  }

  /// Updates all [Neighbor]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Neighbor>> update(
    _is.DatabaseSession session,
    List<Neighbor> rows, {
    _is.ColumnSelections<NeighborTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Neighbor>(
      rows,
      columns: columns?.call(Neighbor.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Neighbor]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Neighbor> updateRow(
    _is.DatabaseSession session,
    Neighbor row, {
    _is.ColumnSelections<NeighborTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Neighbor>(
      row,
      columns: columns?.call(Neighbor.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Neighbor] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Neighbor?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NeighborUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Neighbor>(
      id,
      columnValues: columnValues(Neighbor.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Neighbor]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Neighbor>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NeighborUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<NeighborTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborTable>? orderBy,
    _is.OrderByListBuilder<NeighborTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Neighbor>(
      columnValues: columnValues(Neighbor.t.updateTable),
      where: where(Neighbor.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Neighbor.t),
      orderByList: orderByList?.call(Neighbor.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Neighbor]s in the list and returns the deleted rows.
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
  Future<List<Neighbor>> delete(
    _is.DatabaseSession session,
    List<Neighbor> rows, {
    _is.OrderByBuilder<NeighborTable>? orderBy,
    _is.OrderByListBuilder<NeighborTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Neighbor>(
      rows,
      orderBy: orderBy?.call(Neighbor.t),
      orderByList: orderByList?.call(Neighbor.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Neighbor].
  Future<Neighbor> deleteRow(
    _is.DatabaseSession session,
    Neighbor row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Neighbor>(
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
  Future<List<Neighbor>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NeighborTable> where,
    _is.OrderByBuilder<NeighborTable>? orderBy,
    _is.OrderByListBuilder<NeighborTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Neighbor>(
      where: where(Neighbor.t),
      orderBy: orderBy?.call(Neighbor.t),
      orderByList: orderByList?.call(Neighbor.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Neighbor>(
      where: where?.call(Neighbor.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Neighbor] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NeighborTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Neighbor>(
      where: where(Neighbor.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
