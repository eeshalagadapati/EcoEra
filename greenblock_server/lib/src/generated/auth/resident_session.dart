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

/// Persisted authentication session for an EcoEra resident or operations user.
abstract class ResidentSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ResidentSession._({
    this.id,
    required this.tokenHash,
    required this.neighborId,
    required this.role,
    required this.createdAt,
    required this.expiresAt,
  });

  factory ResidentSession({
    int? id,
    required String tokenHash,
    required int neighborId,
    required String role,
    required DateTime createdAt,
    required DateTime expiresAt,
  }) = _ResidentSessionImpl;

  factory ResidentSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResidentSession(
      id: jsonSerialization['id'] as int?,
      tokenHash: jsonSerialization['tokenHash'] as String,
      neighborId: jsonSerialization['neighborId'] as int,
      role: jsonSerialization['role'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  static final t = ResidentSessionTable();

  static const db = ResidentSessionRepository._();

  @override
  int? id;

  /// SHA-256 hash of the bearer token presented by the client.
  String tokenHash;

  /// Resident ID from the neighbor table.
  int neighborId;

  /// Role assigned to this session ('resident', 'reviewer', or 'verifier').
  String role;

  /// Timestamp when the session was issued.
  DateTime createdAt;

  /// Timestamp when the session expires.
  DateTime expiresAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ResidentSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ResidentSession copyWith({
    int? id,
    String? tokenHash,
    int? neighborId,
    String? role,
    DateTime? createdAt,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResidentSession',
      if (id != null) 'id': id,
      'tokenHash': tokenHash,
      'neighborId': neighborId,
      'role': role,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResidentSession',
      if (id != null) 'id': id,
      'tokenHash': tokenHash,
      'neighborId': neighborId,
      'role': role,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  static ResidentSessionInclude include() {
    return ResidentSessionInclude._();
  }

  static ResidentSessionIncludeList includeList({
    _is.WhereExpressionBuilder<ResidentSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResidentSessionTable>? orderBy,
    _is.OrderByListBuilder<ResidentSessionTable>? orderByList,
    ResidentSessionInclude? include,
  }) {
    return ResidentSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ResidentSession.t),
      orderByList: orderByList?.call(ResidentSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ResidentSessionImpl extends ResidentSession {
  _ResidentSessionImpl({
    int? id,
    required String tokenHash,
    required int neighborId,
    required String role,
    required DateTime createdAt,
    required DateTime expiresAt,
  }) : super._(
         id: id,
         tokenHash: tokenHash,
         neighborId: neighborId,
         role: role,
         createdAt: createdAt,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [ResidentSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ResidentSession copyWith({
    Object? id = _Undefined,
    String? tokenHash,
    int? neighborId,
    String? role,
    DateTime? createdAt,
    DateTime? expiresAt,
  }) {
    return ResidentSession(
      id: id is int? ? id : this.id,
      tokenHash: tokenHash ?? this.tokenHash,
      neighborId: neighborId ?? this.neighborId,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}

class ResidentSessionUpdateTable extends _is.UpdateTable<ResidentSessionTable> {
  ResidentSessionUpdateTable(super.table);

  _is.ColumnValue<String, String> tokenHash(String value) => _is.ColumnValue(
    table.tokenHash,
    value,
  );

  _is.ColumnValue<int, int> neighborId(int value) => _is.ColumnValue(
    table.neighborId,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );
}

class ResidentSessionTable extends _is.Table<int?> {
  ResidentSessionTable({super.tableRelation})
    : super(tableName: 'resident_session') {
    updateTable = ResidentSessionUpdateTable(this);
    tokenHash = _is.ColumnString(
      'tokenHash',
      this,
    );
    neighborId = _is.ColumnInt(
      'neighborId',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
  }

  late final ResidentSessionUpdateTable updateTable;

  /// SHA-256 hash of the bearer token presented by the client.
  late final _is.ColumnString tokenHash;

  /// Resident ID from the neighbor table.
  late final _is.ColumnInt neighborId;

  /// Role assigned to this session ('resident', 'reviewer', or 'verifier').
  late final _is.ColumnString role;

  /// Timestamp when the session was issued.
  late final _is.ColumnDateTime createdAt;

  /// Timestamp when the session expires.
  late final _is.ColumnDateTime expiresAt;

  @override
  List<_is.Column> get columns => [
    id,
    tokenHash,
    neighborId,
    role,
    createdAt,
    expiresAt,
  ];
}

class ResidentSessionInclude extends _is.IncludeObject {
  ResidentSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ResidentSession.t;
}

class ResidentSessionIncludeList extends _is.IncludeList {
  ResidentSessionIncludeList._({
    _is.WhereExpressionBuilder<ResidentSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ResidentSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ResidentSession.t;
}

class ResidentSessionRepository {
  const ResidentSessionRepository._();

  /// Returns a list of [ResidentSession]s matching the given query parameters.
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
  Future<List<ResidentSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResidentSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResidentSessionTable>? orderBy,
    _is.OrderByListBuilder<ResidentSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ResidentSession>(
      where: where?.call(ResidentSession.t),
      orderBy: orderBy?.call(ResidentSession.t),
      orderByList: orderByList?.call(ResidentSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ResidentSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ResidentSession.t`.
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
  _ida.Stream<List<ResidentSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResidentSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResidentSessionTable>? orderBy,
    _is.OrderByListBuilder<ResidentSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ResidentSession>(
      where: where?.call(ResidentSession.t),
      orderBy: orderBy?.call(ResidentSession.t),
      orderByList: orderByList?.call(ResidentSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ResidentSession] matching the given query parameters.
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
  Future<ResidentSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResidentSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<ResidentSessionTable>? orderBy,
    _is.OrderByListBuilder<ResidentSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ResidentSession>(
      where: where?.call(ResidentSession.t),
      orderBy: orderBy?.call(ResidentSession.t),
      orderByList: orderByList?.call(ResidentSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ResidentSession] by its [id] or null if no such row exists.
  Future<ResidentSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ResidentSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ResidentSession]s in the list and returns the inserted rows.
  ///
  /// The returned [ResidentSession]s will have their `id` fields set.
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
  Future<List<ResidentSession>> insert(
    _is.DatabaseSession session,
    List<ResidentSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ResidentSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ResidentSession] and returns the inserted row.
  ///
  /// The returned [ResidentSession] will have its `id` field set.
  Future<ResidentSession> insertRow(
    _is.DatabaseSession session,
    ResidentSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ResidentSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ResidentSession]s in the list and returns the resulting rows.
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
  /// The returned [ResidentSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResidentSession>> upsert(
    _is.DatabaseSession session,
    List<ResidentSession> rows, {
    required _is.ColumnSelections<ResidentSessionTable> conflictColumns,
    _is.ColumnSelections<ResidentSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<ResidentSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ResidentSession>(
      rows,
      conflictColumns: conflictColumns(ResidentSession.t),
      updateColumns: updateColumns?.call(ResidentSession.t),
      updateWhere: updateWhere?.call(ResidentSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ResidentSession] and returns the resulting row.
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
  /// The returned [ResidentSession] will have its `id` field set.
  Future<ResidentSession?> upsertRow(
    _is.DatabaseSession session,
    ResidentSession row, {
    required _is.ColumnSelections<ResidentSessionTable> conflictColumns,
    _is.ColumnSelections<ResidentSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<ResidentSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ResidentSession>(
      row,
      conflictColumns: conflictColumns(ResidentSession.t),
      updateColumns: updateColumns?.call(ResidentSession.t),
      updateWhere: updateWhere?.call(ResidentSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [ResidentSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResidentSession>> update(
    _is.DatabaseSession session,
    List<ResidentSession> rows, {
    _is.ColumnSelections<ResidentSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ResidentSession>(
      rows,
      columns: columns?.call(ResidentSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ResidentSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ResidentSession> updateRow(
    _is.DatabaseSession session,
    ResidentSession row, {
    _is.ColumnSelections<ResidentSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ResidentSession>(
      row,
      columns: columns?.call(ResidentSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ResidentSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ResidentSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ResidentSessionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ResidentSession>(
      id,
      columnValues: columnValues(ResidentSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ResidentSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ResidentSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ResidentSessionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ResidentSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ResidentSessionTable>? orderBy,
    _is.OrderByListBuilder<ResidentSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ResidentSession>(
      columnValues: columnValues(ResidentSession.t.updateTable),
      where: where(ResidentSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ResidentSession.t),
      orderByList: orderByList?.call(ResidentSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ResidentSession]s in the list and returns the deleted rows.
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
  Future<List<ResidentSession>> delete(
    _is.DatabaseSession session,
    List<ResidentSession> rows, {
    _is.OrderByBuilder<ResidentSessionTable>? orderBy,
    _is.OrderByListBuilder<ResidentSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ResidentSession>(
      rows,
      orderBy: orderBy?.call(ResidentSession.t),
      orderByList: orderByList?.call(ResidentSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ResidentSession].
  Future<ResidentSession> deleteRow(
    _is.DatabaseSession session,
    ResidentSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ResidentSession>(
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
  Future<List<ResidentSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ResidentSessionTable> where,
    _is.OrderByBuilder<ResidentSessionTable>? orderBy,
    _is.OrderByListBuilder<ResidentSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ResidentSession>(
      where: where(ResidentSession.t),
      orderBy: orderBy?.call(ResidentSession.t),
      orderByList: orderByList?.call(ResidentSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ResidentSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ResidentSession>(
      where: where?.call(ResidentSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ResidentSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ResidentSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ResidentSession>(
      where: where(ResidentSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
