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

/// Immutable points ledger transaction awarded by the backend.
/// Never store points only as a mutable total, and never accept writes from Flutter directly.
abstract class PointsLedgerEntry
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PointsLedgerEntry._({
    this.id,
    required this.userId,
    required this.neighborhoodId,
    required this.actionRecordId,
    required this.reasonType,
    required this.pointsAwarded,
    required this.idempotencyKey,
    this.note,
    required this.createdAt,
  });

  factory PointsLedgerEntry({
    int? id,
    required int userId,
    required int neighborhoodId,
    required int actionRecordId,
    required String reasonType,
    required int pointsAwarded,
    required String idempotencyKey,
    String? note,
    required DateTime createdAt,
  }) = _PointsLedgerEntryImpl;

  factory PointsLedgerEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return PointsLedgerEntry(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      neighborhoodId: jsonSerialization['neighborhoodId'] as int,
      actionRecordId: jsonSerialization['actionRecordId'] as int,
      reasonType: jsonSerialization['reasonType'] as String,
      pointsAwarded: jsonSerialization['pointsAwarded'] as int,
      idempotencyKey: jsonSerialization['idempotencyKey'] as String,
      note: jsonSerialization['note'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = PointsLedgerEntryTable();

  static const db = PointsLedgerEntryRepository._();

  @override
  int? id;

  /// Resident receiving or being adjusted for points.
  int userId;

  /// Neighbourhood credited for this ledger transaction.
  int neighborhoodId;

  /// Qualifying source action record.
  int actionRecordId;

  /// Transaction reason type (e.g. action_verified, streak_bonus, reversal).
  String reasonType;

  /// Signed integer points delta (positive for awards, negative only for reversals).
  int pointsAwarded;

  /// Unique idempotency key preventing duplicate awards (e.g. action_verified:<actionRecordId>).
  String idempotencyKey;

  /// Optional explanation note for auditing.
  String? note;

  /// Creation timestamp (UTC).
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PointsLedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PointsLedgerEntry copyWith({
    int? id,
    int? userId,
    int? neighborhoodId,
    int? actionRecordId,
    String? reasonType,
    int? pointsAwarded,
    String? idempotencyKey,
    String? note,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PointsLedgerEntry',
      if (id != null) 'id': id,
      'userId': userId,
      'neighborhoodId': neighborhoodId,
      'actionRecordId': actionRecordId,
      'reasonType': reasonType,
      'pointsAwarded': pointsAwarded,
      'idempotencyKey': idempotencyKey,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PointsLedgerEntry',
      if (id != null) 'id': id,
      'userId': userId,
      'neighborhoodId': neighborhoodId,
      'actionRecordId': actionRecordId,
      'reasonType': reasonType,
      'pointsAwarded': pointsAwarded,
      'idempotencyKey': idempotencyKey,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  static PointsLedgerEntryInclude include() {
    return PointsLedgerEntryInclude._();
  }

  static PointsLedgerEntryIncludeList includeList({
    _is.WhereExpressionBuilder<PointsLedgerEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PointsLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<PointsLedgerEntryTable>? orderByList,
    PointsLedgerEntryInclude? include,
  }) {
    return PointsLedgerEntryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PointsLedgerEntry.t),
      orderByList: orderByList?.call(PointsLedgerEntry.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PointsLedgerEntryImpl extends PointsLedgerEntry {
  _PointsLedgerEntryImpl({
    int? id,
    required int userId,
    required int neighborhoodId,
    required int actionRecordId,
    required String reasonType,
    required int pointsAwarded,
    required String idempotencyKey,
    String? note,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         neighborhoodId: neighborhoodId,
         actionRecordId: actionRecordId,
         reasonType: reasonType,
         pointsAwarded: pointsAwarded,
         idempotencyKey: idempotencyKey,
         note: note,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PointsLedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PointsLedgerEntry copyWith({
    Object? id = _Undefined,
    int? userId,
    int? neighborhoodId,
    int? actionRecordId,
    String? reasonType,
    int? pointsAwarded,
    String? idempotencyKey,
    Object? note = _Undefined,
    DateTime? createdAt,
  }) {
    return PointsLedgerEntry(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      neighborhoodId: neighborhoodId ?? this.neighborhoodId,
      actionRecordId: actionRecordId ?? this.actionRecordId,
      reasonType: reasonType ?? this.reasonType,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PointsLedgerEntryUpdateTable
    extends _is.UpdateTable<PointsLedgerEntryTable> {
  PointsLedgerEntryUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> neighborhoodId(int value) => _is.ColumnValue(
    table.neighborhoodId,
    value,
  );

  _is.ColumnValue<int, int> actionRecordId(int value) => _is.ColumnValue(
    table.actionRecordId,
    value,
  );

  _is.ColumnValue<String, String> reasonType(String value) => _is.ColumnValue(
    table.reasonType,
    value,
  );

  _is.ColumnValue<int, int> pointsAwarded(int value) => _is.ColumnValue(
    table.pointsAwarded,
    value,
  );

  _is.ColumnValue<String, String> idempotencyKey(String value) =>
      _is.ColumnValue(
        table.idempotencyKey,
        value,
      );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PointsLedgerEntryTable extends _is.Table<int?> {
  PointsLedgerEntryTable({super.tableRelation})
    : super(tableName: 'points_ledger_entry') {
    updateTable = PointsLedgerEntryUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    neighborhoodId = _is.ColumnInt(
      'neighborhoodId',
      this,
    );
    actionRecordId = _is.ColumnInt(
      'actionRecordId',
      this,
    );
    reasonType = _is.ColumnString(
      'reasonType',
      this,
    );
    pointsAwarded = _is.ColumnInt(
      'pointsAwarded',
      this,
    );
    idempotencyKey = _is.ColumnString(
      'idempotencyKey',
      this,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final PointsLedgerEntryUpdateTable updateTable;

  /// Resident receiving or being adjusted for points.
  late final _is.ColumnInt userId;

  /// Neighbourhood credited for this ledger transaction.
  late final _is.ColumnInt neighborhoodId;

  /// Qualifying source action record.
  late final _is.ColumnInt actionRecordId;

  /// Transaction reason type (e.g. action_verified, streak_bonus, reversal).
  late final _is.ColumnString reasonType;

  /// Signed integer points delta (positive for awards, negative only for reversals).
  late final _is.ColumnInt pointsAwarded;

  /// Unique idempotency key preventing duplicate awards (e.g. action_verified:<actionRecordId>).
  late final _is.ColumnString idempotencyKey;

  /// Optional explanation note for auditing.
  late final _is.ColumnString note;

  /// Creation timestamp (UTC).
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    neighborhoodId,
    actionRecordId,
    reasonType,
    pointsAwarded,
    idempotencyKey,
    note,
    createdAt,
  ];
}

class PointsLedgerEntryInclude extends _is.IncludeObject {
  PointsLedgerEntryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PointsLedgerEntry.t;
}

class PointsLedgerEntryIncludeList extends _is.IncludeList {
  PointsLedgerEntryIncludeList._({
    _is.WhereExpressionBuilder<PointsLedgerEntryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PointsLedgerEntry.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PointsLedgerEntry.t;
}

class PointsLedgerEntryRepository {
  const PointsLedgerEntryRepository._();

  /// Returns a list of [PointsLedgerEntry]s matching the given query parameters.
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
  Future<List<PointsLedgerEntry>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PointsLedgerEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PointsLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<PointsLedgerEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PointsLedgerEntry>(
      where: where?.call(PointsLedgerEntry.t),
      orderBy: orderBy?.call(PointsLedgerEntry.t),
      orderByList: orderByList?.call(PointsLedgerEntry.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PointsLedgerEntry]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PointsLedgerEntry.t`.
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
  _ida.Stream<List<PointsLedgerEntry>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PointsLedgerEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PointsLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<PointsLedgerEntryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PointsLedgerEntry>(
      where: where?.call(PointsLedgerEntry.t),
      orderBy: orderBy?.call(PointsLedgerEntry.t),
      orderByList: orderByList?.call(PointsLedgerEntry.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PointsLedgerEntry] matching the given query parameters.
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
  Future<PointsLedgerEntry?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PointsLedgerEntryTable>? where,
    int? offset,
    _is.OrderByBuilder<PointsLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<PointsLedgerEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PointsLedgerEntry>(
      where: where?.call(PointsLedgerEntry.t),
      orderBy: orderBy?.call(PointsLedgerEntry.t),
      orderByList: orderByList?.call(PointsLedgerEntry.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PointsLedgerEntry] by its [id] or null if no such row exists.
  Future<PointsLedgerEntry?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PointsLedgerEntry>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PointsLedgerEntry]s in the list and returns the inserted rows.
  ///
  /// The returned [PointsLedgerEntry]s will have their `id` fields set.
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
  Future<List<PointsLedgerEntry>> insert(
    _is.DatabaseSession session,
    List<PointsLedgerEntry> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PointsLedgerEntry>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PointsLedgerEntry] and returns the inserted row.
  ///
  /// The returned [PointsLedgerEntry] will have its `id` field set.
  Future<PointsLedgerEntry> insertRow(
    _is.DatabaseSession session,
    PointsLedgerEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PointsLedgerEntry>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PointsLedgerEntry]s in the list and returns the resulting rows.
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
  /// The returned [PointsLedgerEntry]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PointsLedgerEntry>> upsert(
    _is.DatabaseSession session,
    List<PointsLedgerEntry> rows, {
    required _is.ColumnSelections<PointsLedgerEntryTable> conflictColumns,
    _is.ColumnSelections<PointsLedgerEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<PointsLedgerEntryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PointsLedgerEntry>(
      rows,
      conflictColumns: conflictColumns(PointsLedgerEntry.t),
      updateColumns: updateColumns?.call(PointsLedgerEntry.t),
      updateWhere: updateWhere?.call(PointsLedgerEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PointsLedgerEntry] and returns the resulting row.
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
  /// The returned [PointsLedgerEntry] will have its `id` field set.
  Future<PointsLedgerEntry?> upsertRow(
    _is.DatabaseSession session,
    PointsLedgerEntry row, {
    required _is.ColumnSelections<PointsLedgerEntryTable> conflictColumns,
    _is.ColumnSelections<PointsLedgerEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<PointsLedgerEntryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PointsLedgerEntry>(
      row,
      conflictColumns: conflictColumns(PointsLedgerEntry.t),
      updateColumns: updateColumns?.call(PointsLedgerEntry.t),
      updateWhere: updateWhere?.call(PointsLedgerEntry.t),
      transaction: transaction,
    );
  }

  /// Updates all [PointsLedgerEntry]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PointsLedgerEntry>> update(
    _is.DatabaseSession session,
    List<PointsLedgerEntry> rows, {
    _is.ColumnSelections<PointsLedgerEntryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PointsLedgerEntry>(
      rows,
      columns: columns?.call(PointsLedgerEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PointsLedgerEntry]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PointsLedgerEntry> updateRow(
    _is.DatabaseSession session,
    PointsLedgerEntry row, {
    _is.ColumnSelections<PointsLedgerEntryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PointsLedgerEntry>(
      row,
      columns: columns?.call(PointsLedgerEntry.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PointsLedgerEntry] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PointsLedgerEntry?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PointsLedgerEntryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PointsLedgerEntry>(
      id,
      columnValues: columnValues(PointsLedgerEntry.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PointsLedgerEntry]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PointsLedgerEntry>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PointsLedgerEntryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<PointsLedgerEntryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PointsLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<PointsLedgerEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PointsLedgerEntry>(
      columnValues: columnValues(PointsLedgerEntry.t.updateTable),
      where: where(PointsLedgerEntry.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PointsLedgerEntry.t),
      orderByList: orderByList?.call(PointsLedgerEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PointsLedgerEntry]s in the list and returns the deleted rows.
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
  Future<List<PointsLedgerEntry>> delete(
    _is.DatabaseSession session,
    List<PointsLedgerEntry> rows, {
    _is.OrderByBuilder<PointsLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<PointsLedgerEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PointsLedgerEntry>(
      rows,
      orderBy: orderBy?.call(PointsLedgerEntry.t),
      orderByList: orderByList?.call(PointsLedgerEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PointsLedgerEntry].
  Future<PointsLedgerEntry> deleteRow(
    _is.DatabaseSession session,
    PointsLedgerEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PointsLedgerEntry>(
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
  Future<List<PointsLedgerEntry>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PointsLedgerEntryTable> where,
    _is.OrderByBuilder<PointsLedgerEntryTable>? orderBy,
    _is.OrderByListBuilder<PointsLedgerEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PointsLedgerEntry>(
      where: where(PointsLedgerEntry.t),
      orderBy: orderBy?.call(PointsLedgerEntry.t),
      orderByList: orderByList?.call(PointsLedgerEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PointsLedgerEntryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PointsLedgerEntry>(
      where: where?.call(PointsLedgerEntry.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PointsLedgerEntry] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PointsLedgerEntryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PointsLedgerEntry>(
      where: where(PointsLedgerEntry.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
