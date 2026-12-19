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

/// Cached civic score snapshot for a neighbourhood and reporting period.
/// Leaderboard rank is intentionally NOT stored here; calculate it at query time from scores or ledger totals.
abstract class NeighborhoodScoreSnapshot
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  NeighborhoodScoreSnapshot._({
    this.id,
    required this.neighborhoodId,
    required this.periodKey,
    required this.periodStartUtc,
    required this.periodEndUtc,
    required this.scoreValue,
    required this.totalLedgerPoints,
    required this.verifiedActionsCount,
    required this.resolvedIssuesCount,
    required this.activeResidentsCount,
    required this.componentBreakdownJson,
    required this.calculatedAt,
  });

  factory NeighborhoodScoreSnapshot({
    int? id,
    required int neighborhoodId,
    required String periodKey,
    required DateTime periodStartUtc,
    required DateTime periodEndUtc,
    required int scoreValue,
    required int totalLedgerPoints,
    required int verifiedActionsCount,
    required int resolvedIssuesCount,
    required int activeResidentsCount,
    required String componentBreakdownJson,
    required DateTime calculatedAt,
  }) = _NeighborhoodScoreSnapshotImpl;

  factory NeighborhoodScoreSnapshot.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NeighborhoodScoreSnapshot(
      id: jsonSerialization['id'] as int?,
      neighborhoodId: jsonSerialization['neighborhoodId'] as int,
      periodKey: jsonSerialization['periodKey'] as String,
      periodStartUtc: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['periodStartUtc'],
      ),
      periodEndUtc: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['periodEndUtc'],
      ),
      scoreValue: jsonSerialization['scoreValue'] as int,
      totalLedgerPoints: jsonSerialization['totalLedgerPoints'] as int,
      verifiedActionsCount: jsonSerialization['verifiedActionsCount'] as int,
      resolvedIssuesCount: jsonSerialization['resolvedIssuesCount'] as int,
      activeResidentsCount: jsonSerialization['activeResidentsCount'] as int,
      componentBreakdownJson:
          jsonSerialization['componentBreakdownJson'] as String,
      calculatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['calculatedAt'],
      ),
    );
  }

  static final t = NeighborhoodScoreSnapshotTable();

  static const db = NeighborhoodScoreSnapshotRepository._();

  @override
  int? id;

  /// Neighbourhood being scored.
  int neighborhoodId;

  /// Canonical UTC period identifier (e.g. 2026-W51, 2026-12, all-time).
  String periodKey;

  /// Inclusive period start timestamp (UTC).
  DateTime periodStartUtc;

  /// Exclusive period end timestamp (UTC).
  DateTime periodEndUtc;

  /// Calculated composite civic score value for this period.
  int scoreValue;

  /// Component total: sum of points_ledger_entry.pointsAwarded inside the period.
  int totalLedgerPoints;

  /// Component total: count of verified actions inside the period.
  int verifiedActionsCount;

  /// Component total: count of resolved issue reports inside the period.
  int resolvedIssuesCount;

  /// Component total: distinct active users contributing inside the period.
  int activeResidentsCount;

  /// JSON breakdown describing weights and sub-scores explaining scoreValue.
  String componentBreakdownJson;

  /// Timestamp when this snapshot was calculated (UTC).
  DateTime calculatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [NeighborhoodScoreSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NeighborhoodScoreSnapshot copyWith({
    int? id,
    int? neighborhoodId,
    String? periodKey,
    DateTime? periodStartUtc,
    DateTime? periodEndUtc,
    int? scoreValue,
    int? totalLedgerPoints,
    int? verifiedActionsCount,
    int? resolvedIssuesCount,
    int? activeResidentsCount,
    String? componentBreakdownJson,
    DateTime? calculatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NeighborhoodScoreSnapshot',
      if (id != null) 'id': id,
      'neighborhoodId': neighborhoodId,
      'periodKey': periodKey,
      'periodStartUtc': periodStartUtc.toJson(),
      'periodEndUtc': periodEndUtc.toJson(),
      'scoreValue': scoreValue,
      'totalLedgerPoints': totalLedgerPoints,
      'verifiedActionsCount': verifiedActionsCount,
      'resolvedIssuesCount': resolvedIssuesCount,
      'activeResidentsCount': activeResidentsCount,
      'componentBreakdownJson': componentBreakdownJson,
      'calculatedAt': calculatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NeighborhoodScoreSnapshot',
      if (id != null) 'id': id,
      'neighborhoodId': neighborhoodId,
      'periodKey': periodKey,
      'periodStartUtc': periodStartUtc.toJson(),
      'periodEndUtc': periodEndUtc.toJson(),
      'scoreValue': scoreValue,
      'totalLedgerPoints': totalLedgerPoints,
      'verifiedActionsCount': verifiedActionsCount,
      'resolvedIssuesCount': resolvedIssuesCount,
      'activeResidentsCount': activeResidentsCount,
      'componentBreakdownJson': componentBreakdownJson,
      'calculatedAt': calculatedAt.toJson(),
    };
  }

  static NeighborhoodScoreSnapshotInclude include() {
    return NeighborhoodScoreSnapshotInclude._();
  }

  static NeighborhoodScoreSnapshotIncludeList includeList({
    _is.WhereExpressionBuilder<NeighborhoodScoreSnapshotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborhoodScoreSnapshotTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodScoreSnapshotTable>? orderByList,
    NeighborhoodScoreSnapshotInclude? include,
  }) {
    return NeighborhoodScoreSnapshotIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NeighborhoodScoreSnapshot.t),
      orderByList: orderByList?.call(NeighborhoodScoreSnapshot.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NeighborhoodScoreSnapshotImpl extends NeighborhoodScoreSnapshot {
  _NeighborhoodScoreSnapshotImpl({
    int? id,
    required int neighborhoodId,
    required String periodKey,
    required DateTime periodStartUtc,
    required DateTime periodEndUtc,
    required int scoreValue,
    required int totalLedgerPoints,
    required int verifiedActionsCount,
    required int resolvedIssuesCount,
    required int activeResidentsCount,
    required String componentBreakdownJson,
    required DateTime calculatedAt,
  }) : super._(
         id: id,
         neighborhoodId: neighborhoodId,
         periodKey: periodKey,
         periodStartUtc: periodStartUtc,
         periodEndUtc: periodEndUtc,
         scoreValue: scoreValue,
         totalLedgerPoints: totalLedgerPoints,
         verifiedActionsCount: verifiedActionsCount,
         resolvedIssuesCount: resolvedIssuesCount,
         activeResidentsCount: activeResidentsCount,
         componentBreakdownJson: componentBreakdownJson,
         calculatedAt: calculatedAt,
       );

  /// Returns a shallow copy of this [NeighborhoodScoreSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NeighborhoodScoreSnapshot copyWith({
    Object? id = _Undefined,
    int? neighborhoodId,
    String? periodKey,
    DateTime? periodStartUtc,
    DateTime? periodEndUtc,
    int? scoreValue,
    int? totalLedgerPoints,
    int? verifiedActionsCount,
    int? resolvedIssuesCount,
    int? activeResidentsCount,
    String? componentBreakdownJson,
    DateTime? calculatedAt,
  }) {
    return NeighborhoodScoreSnapshot(
      id: id is int? ? id : this.id,
      neighborhoodId: neighborhoodId ?? this.neighborhoodId,
      periodKey: periodKey ?? this.periodKey,
      periodStartUtc: periodStartUtc ?? this.periodStartUtc,
      periodEndUtc: periodEndUtc ?? this.periodEndUtc,
      scoreValue: scoreValue ?? this.scoreValue,
      totalLedgerPoints: totalLedgerPoints ?? this.totalLedgerPoints,
      verifiedActionsCount: verifiedActionsCount ?? this.verifiedActionsCount,
      resolvedIssuesCount: resolvedIssuesCount ?? this.resolvedIssuesCount,
      activeResidentsCount: activeResidentsCount ?? this.activeResidentsCount,
      componentBreakdownJson:
          componentBreakdownJson ?? this.componentBreakdownJson,
      calculatedAt: calculatedAt ?? this.calculatedAt,
    );
  }
}

class NeighborhoodScoreSnapshotUpdateTable
    extends _is.UpdateTable<NeighborhoodScoreSnapshotTable> {
  NeighborhoodScoreSnapshotUpdateTable(super.table);

  _is.ColumnValue<int, int> neighborhoodId(int value) => _is.ColumnValue(
    table.neighborhoodId,
    value,
  );

  _is.ColumnValue<String, String> periodKey(String value) => _is.ColumnValue(
    table.periodKey,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> periodStartUtc(DateTime value) =>
      _is.ColumnValue(
        table.periodStartUtc,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> periodEndUtc(DateTime value) =>
      _is.ColumnValue(
        table.periodEndUtc,
        value,
      );

  _is.ColumnValue<int, int> scoreValue(int value) => _is.ColumnValue(
    table.scoreValue,
    value,
  );

  _is.ColumnValue<int, int> totalLedgerPoints(int value) => _is.ColumnValue(
    table.totalLedgerPoints,
    value,
  );

  _is.ColumnValue<int, int> verifiedActionsCount(int value) => _is.ColumnValue(
    table.verifiedActionsCount,
    value,
  );

  _is.ColumnValue<int, int> resolvedIssuesCount(int value) => _is.ColumnValue(
    table.resolvedIssuesCount,
    value,
  );

  _is.ColumnValue<int, int> activeResidentsCount(int value) => _is.ColumnValue(
    table.activeResidentsCount,
    value,
  );

  _is.ColumnValue<String, String> componentBreakdownJson(String value) =>
      _is.ColumnValue(
        table.componentBreakdownJson,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> calculatedAt(DateTime value) =>
      _is.ColumnValue(
        table.calculatedAt,
        value,
      );
}

class NeighborhoodScoreSnapshotTable extends _is.Table<int?> {
  NeighborhoodScoreSnapshotTable({super.tableRelation})
    : super(tableName: 'neighborhood_score_snapshot') {
    updateTable = NeighborhoodScoreSnapshotUpdateTable(this);
    neighborhoodId = _is.ColumnInt(
      'neighborhoodId',
      this,
    );
    periodKey = _is.ColumnString(
      'periodKey',
      this,
    );
    periodStartUtc = _is.ColumnDateTime(
      'periodStartUtc',
      this,
    );
    periodEndUtc = _is.ColumnDateTime(
      'periodEndUtc',
      this,
    );
    scoreValue = _is.ColumnInt(
      'scoreValue',
      this,
    );
    totalLedgerPoints = _is.ColumnInt(
      'totalLedgerPoints',
      this,
    );
    verifiedActionsCount = _is.ColumnInt(
      'verifiedActionsCount',
      this,
    );
    resolvedIssuesCount = _is.ColumnInt(
      'resolvedIssuesCount',
      this,
    );
    activeResidentsCount = _is.ColumnInt(
      'activeResidentsCount',
      this,
    );
    componentBreakdownJson = _is.ColumnString(
      'componentBreakdownJson',
      this,
    );
    calculatedAt = _is.ColumnDateTime(
      'calculatedAt',
      this,
    );
  }

  late final NeighborhoodScoreSnapshotUpdateTable updateTable;

  /// Neighbourhood being scored.
  late final _is.ColumnInt neighborhoodId;

  /// Canonical UTC period identifier (e.g. 2026-W51, 2026-12, all-time).
  late final _is.ColumnString periodKey;

  /// Inclusive period start timestamp (UTC).
  late final _is.ColumnDateTime periodStartUtc;

  /// Exclusive period end timestamp (UTC).
  late final _is.ColumnDateTime periodEndUtc;

  /// Calculated composite civic score value for this period.
  late final _is.ColumnInt scoreValue;

  /// Component total: sum of points_ledger_entry.pointsAwarded inside the period.
  late final _is.ColumnInt totalLedgerPoints;

  /// Component total: count of verified actions inside the period.
  late final _is.ColumnInt verifiedActionsCount;

  /// Component total: count of resolved issue reports inside the period.
  late final _is.ColumnInt resolvedIssuesCount;

  /// Component total: distinct active users contributing inside the period.
  late final _is.ColumnInt activeResidentsCount;

  /// JSON breakdown describing weights and sub-scores explaining scoreValue.
  late final _is.ColumnString componentBreakdownJson;

  /// Timestamp when this snapshot was calculated (UTC).
  late final _is.ColumnDateTime calculatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    neighborhoodId,
    periodKey,
    periodStartUtc,
    periodEndUtc,
    scoreValue,
    totalLedgerPoints,
    verifiedActionsCount,
    resolvedIssuesCount,
    activeResidentsCount,
    componentBreakdownJson,
    calculatedAt,
  ];
}

class NeighborhoodScoreSnapshotInclude extends _is.IncludeObject {
  NeighborhoodScoreSnapshotInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => NeighborhoodScoreSnapshot.t;
}

class NeighborhoodScoreSnapshotIncludeList extends _is.IncludeList {
  NeighborhoodScoreSnapshotIncludeList._({
    _is.WhereExpressionBuilder<NeighborhoodScoreSnapshotTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NeighborhoodScoreSnapshot.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => NeighborhoodScoreSnapshot.t;
}

class NeighborhoodScoreSnapshotRepository {
  const NeighborhoodScoreSnapshotRepository._();

  /// Returns a list of [NeighborhoodScoreSnapshot]s matching the given query parameters.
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
  Future<List<NeighborhoodScoreSnapshot>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborhoodScoreSnapshotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborhoodScoreSnapshotTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodScoreSnapshotTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<NeighborhoodScoreSnapshot>(
      where: where?.call(NeighborhoodScoreSnapshot.t),
      orderBy: orderBy?.call(NeighborhoodScoreSnapshot.t),
      orderByList: orderByList?.call(NeighborhoodScoreSnapshot.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [NeighborhoodScoreSnapshot]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `NeighborhoodScoreSnapshot.t`.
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
  _ida.Stream<List<NeighborhoodScoreSnapshot>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborhoodScoreSnapshotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborhoodScoreSnapshotTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodScoreSnapshotTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<NeighborhoodScoreSnapshot>(
      where: where?.call(NeighborhoodScoreSnapshot.t),
      orderBy: orderBy?.call(NeighborhoodScoreSnapshot.t),
      orderByList: orderByList?.call(NeighborhoodScoreSnapshot.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [NeighborhoodScoreSnapshot] matching the given query parameters.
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
  Future<NeighborhoodScoreSnapshot?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborhoodScoreSnapshotTable>? where,
    int? offset,
    _is.OrderByBuilder<NeighborhoodScoreSnapshotTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodScoreSnapshotTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<NeighborhoodScoreSnapshot>(
      where: where?.call(NeighborhoodScoreSnapshot.t),
      orderBy: orderBy?.call(NeighborhoodScoreSnapshot.t),
      orderByList: orderByList?.call(NeighborhoodScoreSnapshot.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [NeighborhoodScoreSnapshot] by its [id] or null if no such row exists.
  Future<NeighborhoodScoreSnapshot?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<NeighborhoodScoreSnapshot>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [NeighborhoodScoreSnapshot]s in the list and returns the inserted rows.
  ///
  /// The returned [NeighborhoodScoreSnapshot]s will have their `id` fields set.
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
  Future<List<NeighborhoodScoreSnapshot>> insert(
    _is.DatabaseSession session,
    List<NeighborhoodScoreSnapshot> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<NeighborhoodScoreSnapshot>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [NeighborhoodScoreSnapshot] and returns the inserted row.
  ///
  /// The returned [NeighborhoodScoreSnapshot] will have its `id` field set.
  Future<NeighborhoodScoreSnapshot> insertRow(
    _is.DatabaseSession session,
    NeighborhoodScoreSnapshot row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<NeighborhoodScoreSnapshot>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [NeighborhoodScoreSnapshot]s in the list and returns the resulting rows.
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
  /// The returned [NeighborhoodScoreSnapshot]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NeighborhoodScoreSnapshot>> upsert(
    _is.DatabaseSession session,
    List<NeighborhoodScoreSnapshot> rows, {
    required _is.ColumnSelections<NeighborhoodScoreSnapshotTable>
    conflictColumns,
    _is.ColumnSelections<NeighborhoodScoreSnapshotTable>? updateColumns,
    _is.WhereExpressionBuilder<NeighborhoodScoreSnapshotTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<NeighborhoodScoreSnapshot>(
      rows,
      conflictColumns: conflictColumns(NeighborhoodScoreSnapshot.t),
      updateColumns: updateColumns?.call(NeighborhoodScoreSnapshot.t),
      updateWhere: updateWhere?.call(NeighborhoodScoreSnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [NeighborhoodScoreSnapshot] and returns the resulting row.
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
  /// The returned [NeighborhoodScoreSnapshot] will have its `id` field set.
  Future<NeighborhoodScoreSnapshot?> upsertRow(
    _is.DatabaseSession session,
    NeighborhoodScoreSnapshot row, {
    required _is.ColumnSelections<NeighborhoodScoreSnapshotTable>
    conflictColumns,
    _is.ColumnSelections<NeighborhoodScoreSnapshotTable>? updateColumns,
    _is.WhereExpressionBuilder<NeighborhoodScoreSnapshotTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<NeighborhoodScoreSnapshot>(
      row,
      conflictColumns: conflictColumns(NeighborhoodScoreSnapshot.t),
      updateColumns: updateColumns?.call(NeighborhoodScoreSnapshot.t),
      updateWhere: updateWhere?.call(NeighborhoodScoreSnapshot.t),
      transaction: transaction,
    );
  }

  /// Updates all [NeighborhoodScoreSnapshot]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NeighborhoodScoreSnapshot>> update(
    _is.DatabaseSession session,
    List<NeighborhoodScoreSnapshot> rows, {
    _is.ColumnSelections<NeighborhoodScoreSnapshotTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<NeighborhoodScoreSnapshot>(
      rows,
      columns: columns?.call(NeighborhoodScoreSnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [NeighborhoodScoreSnapshot]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NeighborhoodScoreSnapshot> updateRow(
    _is.DatabaseSession session,
    NeighborhoodScoreSnapshot row, {
    _is.ColumnSelections<NeighborhoodScoreSnapshotTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<NeighborhoodScoreSnapshot>(
      row,
      columns: columns?.call(NeighborhoodScoreSnapshot.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NeighborhoodScoreSnapshot] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NeighborhoodScoreSnapshot?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NeighborhoodScoreSnapshotUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<NeighborhoodScoreSnapshot>(
      id,
      columnValues: columnValues(NeighborhoodScoreSnapshot.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NeighborhoodScoreSnapshot]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<NeighborhoodScoreSnapshot>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NeighborhoodScoreSnapshotUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<NeighborhoodScoreSnapshotTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborhoodScoreSnapshotTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodScoreSnapshotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<NeighborhoodScoreSnapshot>(
      columnValues: columnValues(NeighborhoodScoreSnapshot.t.updateTable),
      where: where(NeighborhoodScoreSnapshot.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NeighborhoodScoreSnapshot.t),
      orderByList: orderByList?.call(NeighborhoodScoreSnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [NeighborhoodScoreSnapshot]s in the list and returns the deleted rows.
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
  Future<List<NeighborhoodScoreSnapshot>> delete(
    _is.DatabaseSession session,
    List<NeighborhoodScoreSnapshot> rows, {
    _is.OrderByBuilder<NeighborhoodScoreSnapshotTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodScoreSnapshotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<NeighborhoodScoreSnapshot>(
      rows,
      orderBy: orderBy?.call(NeighborhoodScoreSnapshot.t),
      orderByList: orderByList?.call(NeighborhoodScoreSnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [NeighborhoodScoreSnapshot].
  Future<NeighborhoodScoreSnapshot> deleteRow(
    _is.DatabaseSession session,
    NeighborhoodScoreSnapshot row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NeighborhoodScoreSnapshot>(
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
  Future<List<NeighborhoodScoreSnapshot>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NeighborhoodScoreSnapshotTable> where,
    _is.OrderByBuilder<NeighborhoodScoreSnapshotTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodScoreSnapshotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<NeighborhoodScoreSnapshot>(
      where: where(NeighborhoodScoreSnapshot.t),
      orderBy: orderBy?.call(NeighborhoodScoreSnapshot.t),
      orderByList: orderByList?.call(NeighborhoodScoreSnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborhoodScoreSnapshotTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<NeighborhoodScoreSnapshot>(
      where: where?.call(NeighborhoodScoreSnapshot.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [NeighborhoodScoreSnapshot] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NeighborhoodScoreSnapshotTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<NeighborhoodScoreSnapshot>(
      where: where(NeighborhoodScoreSnapshot.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
