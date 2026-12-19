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

/// Stored educational game participation session for Sort It Right.
/// Kept intentionally separate from verified actions, streaks, and Eco-City ledger points.
abstract class WasteSortSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  WasteSortSession._({
    this.id,
    this.userProfileId,
    this.playerIdentifier,
    required this.gameKey,
    required this.participationType,
    required this.score,
    required this.correctCount,
    required this.totalQuestions,
    required this.completedAt,
  });

  factory WasteSortSession({
    int? id,
    int? userProfileId,
    String? playerIdentifier,
    required String gameKey,
    required String participationType,
    required int score,
    required int correctCount,
    required int totalQuestions,
    required DateTime completedAt,
  }) = _WasteSortSessionImpl;

  factory WasteSortSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return WasteSortSession(
      id: jsonSerialization['id'] as int?,
      userProfileId: jsonSerialization['userProfileId'] as int?,
      playerIdentifier: jsonSerialization['playerIdentifier'] as String?,
      gameKey: jsonSerialization['gameKey'] as String,
      participationType: jsonSerialization['participationType'] as String,
      score: jsonSerialization['score'] as int,
      correctCount: jsonSerialization['correctCount'] as int,
      totalQuestions: jsonSerialization['totalQuestions'] as int,
      completedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['completedAt'],
      ),
    );
  }

  static final t = WasteSortSessionTable();

  static const db = WasteSortSessionRepository._();

  @override
  int? id;

  /// Optional link to an authenticated UserProfile once login is connected.
  int? userProfileId;

  /// Optional lightweight player identifier when no UserProfile is active.
  String? playerIdentifier;

  /// Stable game key ('sort_it_right').
  String gameKey;

  /// Always 'educational_game' to separate learning sessions from verified impact.
  String participationType;

  /// Authoritative score calculated by the server (10 points per correct sort).
  int score;

  /// Authoritative count of correctly sorted items.
  int correctCount;

  /// Total unique curated items validated in this session.
  int totalQuestions;

  /// Server timestamp when this session was saved (UTC).
  DateTime completedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [WasteSortSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WasteSortSession copyWith({
    int? id,
    int? userProfileId,
    String? playerIdentifier,
    String? gameKey,
    String? participationType,
    int? score,
    int? correctCount,
    int? totalQuestions,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WasteSortSession',
      if (id != null) 'id': id,
      if (userProfileId != null) 'userProfileId': userProfileId,
      if (playerIdentifier != null) 'playerIdentifier': playerIdentifier,
      'gameKey': gameKey,
      'participationType': participationType,
      'score': score,
      'correctCount': correctCount,
      'totalQuestions': totalQuestions,
      'completedAt': completedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WasteSortSession',
      if (id != null) 'id': id,
      if (userProfileId != null) 'userProfileId': userProfileId,
      if (playerIdentifier != null) 'playerIdentifier': playerIdentifier,
      'gameKey': gameKey,
      'participationType': participationType,
      'score': score,
      'correctCount': correctCount,
      'totalQuestions': totalQuestions,
      'completedAt': completedAt.toJson(),
    };
  }

  static WasteSortSessionInclude include() {
    return WasteSortSessionInclude._();
  }

  static WasteSortSessionIncludeList includeList({
    _is.WhereExpressionBuilder<WasteSortSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WasteSortSessionTable>? orderBy,
    _is.OrderByListBuilder<WasteSortSessionTable>? orderByList,
    WasteSortSessionInclude? include,
  }) {
    return WasteSortSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WasteSortSession.t),
      orderByList: orderByList?.call(WasteSortSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WasteSortSessionImpl extends WasteSortSession {
  _WasteSortSessionImpl({
    int? id,
    int? userProfileId,
    String? playerIdentifier,
    required String gameKey,
    required String participationType,
    required int score,
    required int correctCount,
    required int totalQuestions,
    required DateTime completedAt,
  }) : super._(
         id: id,
         userProfileId: userProfileId,
         playerIdentifier: playerIdentifier,
         gameKey: gameKey,
         participationType: participationType,
         score: score,
         correctCount: correctCount,
         totalQuestions: totalQuestions,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [WasteSortSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WasteSortSession copyWith({
    Object? id = _Undefined,
    Object? userProfileId = _Undefined,
    Object? playerIdentifier = _Undefined,
    String? gameKey,
    String? participationType,
    int? score,
    int? correctCount,
    int? totalQuestions,
    DateTime? completedAt,
  }) {
    return WasteSortSession(
      id: id is int? ? id : this.id,
      userProfileId: userProfileId is int? ? userProfileId : this.userProfileId,
      playerIdentifier: playerIdentifier is String?
          ? playerIdentifier
          : this.playerIdentifier,
      gameKey: gameKey ?? this.gameKey,
      participationType: participationType ?? this.participationType,
      score: score ?? this.score,
      correctCount: correctCount ?? this.correctCount,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

class WasteSortSessionUpdateTable
    extends _is.UpdateTable<WasteSortSessionTable> {
  WasteSortSessionUpdateTable(super.table);

  _is.ColumnValue<int, int> userProfileId(int? value) => _is.ColumnValue(
    table.userProfileId,
    value,
  );

  _is.ColumnValue<String, String> playerIdentifier(String? value) =>
      _is.ColumnValue(
        table.playerIdentifier,
        value,
      );

  _is.ColumnValue<String, String> gameKey(String value) => _is.ColumnValue(
    table.gameKey,
    value,
  );

  _is.ColumnValue<String, String> participationType(String value) =>
      _is.ColumnValue(
        table.participationType,
        value,
      );

  _is.ColumnValue<int, int> score(int value) => _is.ColumnValue(
    table.score,
    value,
  );

  _is.ColumnValue<int, int> correctCount(int value) => _is.ColumnValue(
    table.correctCount,
    value,
  );

  _is.ColumnValue<int, int> totalQuestions(int value) => _is.ColumnValue(
    table.totalQuestions,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );
}

class WasteSortSessionTable extends _is.Table<int?> {
  WasteSortSessionTable({super.tableRelation})
    : super(tableName: 'waste_sort_session') {
    updateTable = WasteSortSessionUpdateTable(this);
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    playerIdentifier = _is.ColumnString(
      'playerIdentifier',
      this,
    );
    gameKey = _is.ColumnString(
      'gameKey',
      this,
    );
    participationType = _is.ColumnString(
      'participationType',
      this,
    );
    score = _is.ColumnInt(
      'score',
      this,
    );
    correctCount = _is.ColumnInt(
      'correctCount',
      this,
    );
    totalQuestions = _is.ColumnInt(
      'totalQuestions',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
  }

  late final WasteSortSessionUpdateTable updateTable;

  /// Optional link to an authenticated UserProfile once login is connected.
  late final _is.ColumnInt userProfileId;

  /// Optional lightweight player identifier when no UserProfile is active.
  late final _is.ColumnString playerIdentifier;

  /// Stable game key ('sort_it_right').
  late final _is.ColumnString gameKey;

  /// Always 'educational_game' to separate learning sessions from verified impact.
  late final _is.ColumnString participationType;

  /// Authoritative score calculated by the server (10 points per correct sort).
  late final _is.ColumnInt score;

  /// Authoritative count of correctly sorted items.
  late final _is.ColumnInt correctCount;

  /// Total unique curated items validated in this session.
  late final _is.ColumnInt totalQuestions;

  /// Server timestamp when this session was saved (UTC).
  late final _is.ColumnDateTime completedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userProfileId,
    playerIdentifier,
    gameKey,
    participationType,
    score,
    correctCount,
    totalQuestions,
    completedAt,
  ];
}

class WasteSortSessionInclude extends _is.IncludeObject {
  WasteSortSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => WasteSortSession.t;
}

class WasteSortSessionIncludeList extends _is.IncludeList {
  WasteSortSessionIncludeList._({
    _is.WhereExpressionBuilder<WasteSortSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(WasteSortSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => WasteSortSession.t;
}

class WasteSortSessionRepository {
  const WasteSortSessionRepository._();

  /// Returns a list of [WasteSortSession]s matching the given query parameters.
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
  Future<List<WasteSortSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WasteSortSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WasteSortSessionTable>? orderBy,
    _is.OrderByListBuilder<WasteSortSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<WasteSortSession>(
      where: where?.call(WasteSortSession.t),
      orderBy: orderBy?.call(WasteSortSession.t),
      orderByList: orderByList?.call(WasteSortSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [WasteSortSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `WasteSortSession.t`.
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
  _ida.Stream<List<WasteSortSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WasteSortSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WasteSortSessionTable>? orderBy,
    _is.OrderByListBuilder<WasteSortSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<WasteSortSession>(
      where: where?.call(WasteSortSession.t),
      orderBy: orderBy?.call(WasteSortSession.t),
      orderByList: orderByList?.call(WasteSortSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [WasteSortSession] matching the given query parameters.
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
  Future<WasteSortSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WasteSortSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<WasteSortSessionTable>? orderBy,
    _is.OrderByListBuilder<WasteSortSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<WasteSortSession>(
      where: where?.call(WasteSortSession.t),
      orderBy: orderBy?.call(WasteSortSession.t),
      orderByList: orderByList?.call(WasteSortSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [WasteSortSession] by its [id] or null if no such row exists.
  Future<WasteSortSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<WasteSortSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [WasteSortSession]s in the list and returns the inserted rows.
  ///
  /// The returned [WasteSortSession]s will have their `id` fields set.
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
  Future<List<WasteSortSession>> insert(
    _is.DatabaseSession session,
    List<WasteSortSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<WasteSortSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [WasteSortSession] and returns the inserted row.
  ///
  /// The returned [WasteSortSession] will have its `id` field set.
  Future<WasteSortSession> insertRow(
    _is.DatabaseSession session,
    WasteSortSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<WasteSortSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [WasteSortSession]s in the list and returns the resulting rows.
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
  /// The returned [WasteSortSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WasteSortSession>> upsert(
    _is.DatabaseSession session,
    List<WasteSortSession> rows, {
    required _is.ColumnSelections<WasteSortSessionTable> conflictColumns,
    _is.ColumnSelections<WasteSortSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<WasteSortSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<WasteSortSession>(
      rows,
      conflictColumns: conflictColumns(WasteSortSession.t),
      updateColumns: updateColumns?.call(WasteSortSession.t),
      updateWhere: updateWhere?.call(WasteSortSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [WasteSortSession] and returns the resulting row.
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
  /// The returned [WasteSortSession] will have its `id` field set.
  Future<WasteSortSession?> upsertRow(
    _is.DatabaseSession session,
    WasteSortSession row, {
    required _is.ColumnSelections<WasteSortSessionTable> conflictColumns,
    _is.ColumnSelections<WasteSortSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<WasteSortSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<WasteSortSession>(
      row,
      conflictColumns: conflictColumns(WasteSortSession.t),
      updateColumns: updateColumns?.call(WasteSortSession.t),
      updateWhere: updateWhere?.call(WasteSortSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [WasteSortSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WasteSortSession>> update(
    _is.DatabaseSession session,
    List<WasteSortSession> rows, {
    _is.ColumnSelections<WasteSortSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<WasteSortSession>(
      rows,
      columns: columns?.call(WasteSortSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [WasteSortSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<WasteSortSession> updateRow(
    _is.DatabaseSession session,
    WasteSortSession row, {
    _is.ColumnSelections<WasteSortSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<WasteSortSession>(
      row,
      columns: columns?.call(WasteSortSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WasteSortSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<WasteSortSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<WasteSortSessionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<WasteSortSession>(
      id,
      columnValues: columnValues(WasteSortSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [WasteSortSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WasteSortSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WasteSortSessionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<WasteSortSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WasteSortSessionTable>? orderBy,
    _is.OrderByListBuilder<WasteSortSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<WasteSortSession>(
      columnValues: columnValues(WasteSortSession.t.updateTable),
      where: where(WasteSortSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WasteSortSession.t),
      orderByList: orderByList?.call(WasteSortSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [WasteSortSession]s in the list and returns the deleted rows.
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
  Future<List<WasteSortSession>> delete(
    _is.DatabaseSession session,
    List<WasteSortSession> rows, {
    _is.OrderByBuilder<WasteSortSessionTable>? orderBy,
    _is.OrderByListBuilder<WasteSortSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<WasteSortSession>(
      rows,
      orderBy: orderBy?.call(WasteSortSession.t),
      orderByList: orderByList?.call(WasteSortSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [WasteSortSession].
  Future<WasteSortSession> deleteRow(
    _is.DatabaseSession session,
    WasteSortSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<WasteSortSession>(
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
  Future<List<WasteSortSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WasteSortSessionTable> where,
    _is.OrderByBuilder<WasteSortSessionTable>? orderBy,
    _is.OrderByListBuilder<WasteSortSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<WasteSortSession>(
      where: where(WasteSortSession.t),
      orderBy: orderBy?.call(WasteSortSession.t),
      orderByList: orderByList?.call(WasteSortSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WasteSortSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<WasteSortSession>(
      where: where?.call(WasteSortSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [WasteSortSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WasteSortSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<WasteSortSession>(
      where: where(WasteSortSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
