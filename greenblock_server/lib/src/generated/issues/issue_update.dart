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
import '../issues/issue_status.dart' as _ib37fu8q;

/// Chronological status update and audit trail entry for a complaint.
abstract class IssueUpdate
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  IssueUpdate._({
    this.id,
    required this.issueId,
    required this.status,
    required this.title,
    this.notes,
    this.actorUserId,
    required this.actorRole,
    required this.actorLabel,
    this.evidenceUrl,
    required this.createdAt,
  });

  factory IssueUpdate({
    int? id,
    required int issueId,
    required _ib37fu8q.EnvironmentalIssueStatus status,
    required String title,
    String? notes,
    int? actorUserId,
    required String actorRole,
    required String actorLabel,
    String? evidenceUrl,
    required DateTime createdAt,
  }) = _IssueUpdateImpl;

  factory IssueUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return IssueUpdate(
      id: jsonSerialization['id'] as int?,
      issueId: jsonSerialization['issueId'] as int,
      status: _ib37fu8q.EnvironmentalIssueStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      title: jsonSerialization['title'] as String,
      notes: jsonSerialization['notes'] as String?,
      actorUserId: jsonSerialization['actorUserId'] as int?,
      actorRole: jsonSerialization['actorRole'] as String,
      actorLabel: jsonSerialization['actorLabel'] as String,
      evidenceUrl: jsonSerialization['evidenceUrl'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = IssueUpdateTable();

  static const db = IssueUpdateRepository._();

  @override
  int? id;

  /// Parent environmental issue ID.
  int issueId;

  /// Status recorded at this milestone.
  _ib37fu8q.EnvironmentalIssueStatus status;

  /// Short milestone heading shown on the tracking timeline.
  String title;

  /// Detailed note explaining the action or status change.
  String? notes;

  /// Optional user ID of the actor who triggered this update.
  int? actorUserId;

  /// Role of the actor: resident, reviewer, or verifier.
  String actorRole;

  /// Non-private display label for who performed the step.
  String actorLabel;

  /// Optional evidence photo URL attached to this update.
  String? evidenceUrl;

  /// Timestamp when this update occurred.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [IssueUpdate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  IssueUpdate copyWith({
    int? id,
    int? issueId,
    _ib37fu8q.EnvironmentalIssueStatus? status,
    String? title,
    String? notes,
    int? actorUserId,
    String? actorRole,
    String? actorLabel,
    String? evidenceUrl,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IssueUpdate',
      if (id != null) 'id': id,
      'issueId': issueId,
      'status': status.toJson(),
      'title': title,
      if (notes != null) 'notes': notes,
      if (actorUserId != null) 'actorUserId': actorUserId,
      'actorRole': actorRole,
      'actorLabel': actorLabel,
      if (evidenceUrl != null) 'evidenceUrl': evidenceUrl,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IssueUpdate',
      if (id != null) 'id': id,
      'issueId': issueId,
      'status': status.toJson(),
      'title': title,
      if (notes != null) 'notes': notes,
      if (actorUserId != null) 'actorUserId': actorUserId,
      'actorRole': actorRole,
      'actorLabel': actorLabel,
      if (evidenceUrl != null) 'evidenceUrl': evidenceUrl,
      'createdAt': createdAt.toJson(),
    };
  }

  static IssueUpdateInclude include() {
    return IssueUpdateInclude._();
  }

  static IssueUpdateIncludeList includeList({
    _is.WhereExpressionBuilder<IssueUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IssueUpdateTable>? orderBy,
    _is.OrderByListBuilder<IssueUpdateTable>? orderByList,
    IssueUpdateInclude? include,
  }) {
    return IssueUpdateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IssueUpdate.t),
      orderByList: orderByList?.call(IssueUpdate.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IssueUpdateImpl extends IssueUpdate {
  _IssueUpdateImpl({
    int? id,
    required int issueId,
    required _ib37fu8q.EnvironmentalIssueStatus status,
    required String title,
    String? notes,
    int? actorUserId,
    required String actorRole,
    required String actorLabel,
    String? evidenceUrl,
    required DateTime createdAt,
  }) : super._(
         id: id,
         issueId: issueId,
         status: status,
         title: title,
         notes: notes,
         actorUserId: actorUserId,
         actorRole: actorRole,
         actorLabel: actorLabel,
         evidenceUrl: evidenceUrl,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [IssueUpdate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  IssueUpdate copyWith({
    Object? id = _Undefined,
    int? issueId,
    _ib37fu8q.EnvironmentalIssueStatus? status,
    String? title,
    Object? notes = _Undefined,
    Object? actorUserId = _Undefined,
    String? actorRole,
    String? actorLabel,
    Object? evidenceUrl = _Undefined,
    DateTime? createdAt,
  }) {
    return IssueUpdate(
      id: id is int? ? id : this.id,
      issueId: issueId ?? this.issueId,
      status: status ?? this.status,
      title: title ?? this.title,
      notes: notes is String? ? notes : this.notes,
      actorUserId: actorUserId is int? ? actorUserId : this.actorUserId,
      actorRole: actorRole ?? this.actorRole,
      actorLabel: actorLabel ?? this.actorLabel,
      evidenceUrl: evidenceUrl is String? ? evidenceUrl : this.evidenceUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class IssueUpdateUpdateTable extends _is.UpdateTable<IssueUpdateTable> {
  IssueUpdateUpdateTable(super.table);

  _is.ColumnValue<int, int> issueId(int value) => _is.ColumnValue(
    table.issueId,
    value,
  );

  _is.ColumnValue<
    _ib37fu8q.EnvironmentalIssueStatus,
    _ib37fu8q.EnvironmentalIssueStatus
  >
  status(_ib37fu8q.EnvironmentalIssueStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<int, int> actorUserId(int? value) => _is.ColumnValue(
    table.actorUserId,
    value,
  );

  _is.ColumnValue<String, String> actorRole(String value) => _is.ColumnValue(
    table.actorRole,
    value,
  );

  _is.ColumnValue<String, String> actorLabel(String value) => _is.ColumnValue(
    table.actorLabel,
    value,
  );

  _is.ColumnValue<String, String> evidenceUrl(String? value) => _is.ColumnValue(
    table.evidenceUrl,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class IssueUpdateTable extends _is.Table<int?> {
  IssueUpdateTable({super.tableRelation}) : super(tableName: 'issue_update') {
    updateTable = IssueUpdateUpdateTable(this);
    issueId = _is.ColumnInt(
      'issueId',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    actorUserId = _is.ColumnInt(
      'actorUserId',
      this,
    );
    actorRole = _is.ColumnString(
      'actorRole',
      this,
    );
    actorLabel = _is.ColumnString(
      'actorLabel',
      this,
    );
    evidenceUrl = _is.ColumnString(
      'evidenceUrl',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final IssueUpdateUpdateTable updateTable;

  /// Parent environmental issue ID.
  late final _is.ColumnInt issueId;

  /// Status recorded at this milestone.
  late final _is.ColumnEnum<_ib37fu8q.EnvironmentalIssueStatus> status;

  /// Short milestone heading shown on the tracking timeline.
  late final _is.ColumnString title;

  /// Detailed note explaining the action or status change.
  late final _is.ColumnString notes;

  /// Optional user ID of the actor who triggered this update.
  late final _is.ColumnInt actorUserId;

  /// Role of the actor: resident, reviewer, or verifier.
  late final _is.ColumnString actorRole;

  /// Non-private display label for who performed the step.
  late final _is.ColumnString actorLabel;

  /// Optional evidence photo URL attached to this update.
  late final _is.ColumnString evidenceUrl;

  /// Timestamp when this update occurred.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    issueId,
    status,
    title,
    notes,
    actorUserId,
    actorRole,
    actorLabel,
    evidenceUrl,
    createdAt,
  ];
}

class IssueUpdateInclude extends _is.IncludeObject {
  IssueUpdateInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => IssueUpdate.t;
}

class IssueUpdateIncludeList extends _is.IncludeList {
  IssueUpdateIncludeList._({
    _is.WhereExpressionBuilder<IssueUpdateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(IssueUpdate.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => IssueUpdate.t;
}

class IssueUpdateRepository {
  const IssueUpdateRepository._();

  /// Returns a list of [IssueUpdate]s matching the given query parameters.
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
  Future<List<IssueUpdate>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IssueUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IssueUpdateTable>? orderBy,
    _is.OrderByListBuilder<IssueUpdateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<IssueUpdate>(
      where: where?.call(IssueUpdate.t),
      orderBy: orderBy?.call(IssueUpdate.t),
      orderByList: orderByList?.call(IssueUpdate.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [IssueUpdate]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `IssueUpdate.t`.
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
  _ida.Stream<List<IssueUpdate>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IssueUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IssueUpdateTable>? orderBy,
    _is.OrderByListBuilder<IssueUpdateTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<IssueUpdate>(
      where: where?.call(IssueUpdate.t),
      orderBy: orderBy?.call(IssueUpdate.t),
      orderByList: orderByList?.call(IssueUpdate.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [IssueUpdate] matching the given query parameters.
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
  Future<IssueUpdate?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IssueUpdateTable>? where,
    int? offset,
    _is.OrderByBuilder<IssueUpdateTable>? orderBy,
    _is.OrderByListBuilder<IssueUpdateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<IssueUpdate>(
      where: where?.call(IssueUpdate.t),
      orderBy: orderBy?.call(IssueUpdate.t),
      orderByList: orderByList?.call(IssueUpdate.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [IssueUpdate] by its [id] or null if no such row exists.
  Future<IssueUpdate?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<IssueUpdate>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [IssueUpdate]s in the list and returns the inserted rows.
  ///
  /// The returned [IssueUpdate]s will have their `id` fields set.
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
  Future<List<IssueUpdate>> insert(
    _is.DatabaseSession session,
    List<IssueUpdate> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<IssueUpdate>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [IssueUpdate] and returns the inserted row.
  ///
  /// The returned [IssueUpdate] will have its `id` field set.
  Future<IssueUpdate> insertRow(
    _is.DatabaseSession session,
    IssueUpdate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<IssueUpdate>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [IssueUpdate]s in the list and returns the resulting rows.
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
  /// The returned [IssueUpdate]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IssueUpdate>> upsert(
    _is.DatabaseSession session,
    List<IssueUpdate> rows, {
    required _is.ColumnSelections<IssueUpdateTable> conflictColumns,
    _is.ColumnSelections<IssueUpdateTable>? updateColumns,
    _is.WhereExpressionBuilder<IssueUpdateTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<IssueUpdate>(
      rows,
      conflictColumns: conflictColumns(IssueUpdate.t),
      updateColumns: updateColumns?.call(IssueUpdate.t),
      updateWhere: updateWhere?.call(IssueUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [IssueUpdate] and returns the resulting row.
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
  /// The returned [IssueUpdate] will have its `id` field set.
  Future<IssueUpdate?> upsertRow(
    _is.DatabaseSession session,
    IssueUpdate row, {
    required _is.ColumnSelections<IssueUpdateTable> conflictColumns,
    _is.ColumnSelections<IssueUpdateTable>? updateColumns,
    _is.WhereExpressionBuilder<IssueUpdateTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<IssueUpdate>(
      row,
      conflictColumns: conflictColumns(IssueUpdate.t),
      updateColumns: updateColumns?.call(IssueUpdate.t),
      updateWhere: updateWhere?.call(IssueUpdate.t),
      transaction: transaction,
    );
  }

  /// Updates all [IssueUpdate]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IssueUpdate>> update(
    _is.DatabaseSession session,
    List<IssueUpdate> rows, {
    _is.ColumnSelections<IssueUpdateTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<IssueUpdate>(
      rows,
      columns: columns?.call(IssueUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [IssueUpdate]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<IssueUpdate> updateRow(
    _is.DatabaseSession session,
    IssueUpdate row, {
    _is.ColumnSelections<IssueUpdateTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<IssueUpdate>(
      row,
      columns: columns?.call(IssueUpdate.t),
      transaction: transaction,
    );
  }

  /// Updates a single [IssueUpdate] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<IssueUpdate?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<IssueUpdateUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<IssueUpdate>(
      id,
      columnValues: columnValues(IssueUpdate.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [IssueUpdate]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IssueUpdate>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<IssueUpdateUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<IssueUpdateTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IssueUpdateTable>? orderBy,
    _is.OrderByListBuilder<IssueUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<IssueUpdate>(
      columnValues: columnValues(IssueUpdate.t.updateTable),
      where: where(IssueUpdate.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IssueUpdate.t),
      orderByList: orderByList?.call(IssueUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [IssueUpdate]s in the list and returns the deleted rows.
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
  Future<List<IssueUpdate>> delete(
    _is.DatabaseSession session,
    List<IssueUpdate> rows, {
    _is.OrderByBuilder<IssueUpdateTable>? orderBy,
    _is.OrderByListBuilder<IssueUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<IssueUpdate>(
      rows,
      orderBy: orderBy?.call(IssueUpdate.t),
      orderByList: orderByList?.call(IssueUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [IssueUpdate].
  Future<IssueUpdate> deleteRow(
    _is.DatabaseSession session,
    IssueUpdate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<IssueUpdate>(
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
  Future<List<IssueUpdate>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IssueUpdateTable> where,
    _is.OrderByBuilder<IssueUpdateTable>? orderBy,
    _is.OrderByListBuilder<IssueUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<IssueUpdate>(
      where: where(IssueUpdate.t),
      orderBy: orderBy?.call(IssueUpdate.t),
      orderByList: orderByList?.call(IssueUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IssueUpdateTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<IssueUpdate>(
      where: where?.call(IssueUpdate.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [IssueUpdate] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IssueUpdateTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<IssueUpdate>(
      where: where(IssueUpdate.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
