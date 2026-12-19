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
import '../foundation/issue_status.dart' as _i3t1s138;

/// Civic or environmental issue reported by a resident.
abstract class IssueReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  IssueReport._({
    this.id,
    required this.reporterUserId,
    required this.neighborhoodId,
    required this.category,
    required this.title,
    required this.description,
    this.photoRef,
    required this.latitude,
    required this.longitude,
    required this.status,
    this.assignedBody,
    required this.createdAt,
    required this.updatedAt,
    this.resolvedAt,
  });

  factory IssueReport({
    int? id,
    required int reporterUserId,
    required int neighborhoodId,
    required String category,
    required String title,
    required String description,
    String? photoRef,
    required double latitude,
    required double longitude,
    required _i3t1s138.IssueStatus status,
    String? assignedBody,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? resolvedAt,
  }) = _IssueReportImpl;

  factory IssueReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return IssueReport(
      id: jsonSerialization['id'] as int?,
      reporterUserId: jsonSerialization['reporterUserId'] as int,
      neighborhoodId: jsonSerialization['neighborhoodId'] as int,
      category: jsonSerialization['category'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      photoRef: jsonSerialization['photoRef'] as String?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      status: _i3t1s138.IssueStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      assignedBody: jsonSerialization['assignedBody'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
    );
  }

  static final t = IssueReportTable();

  static const db = IssueReportRepository._();

  @override
  int? id;

  /// Resident who submitted this issue report.
  int reporterUserId;

  /// Neighbourhood where the issue is located.
  int neighborhoodId;

  /// Issue category (e.g. waste, drainage, lighting, greenery, road).
  String category;

  /// Short summary title.
  String title;

  /// Detailed description of the issue.
  String description;

  /// Optional object-storage key or URL for the issue photo (never raw bytes).
  String? photoRef;

  /// WGS84 latitude coordinate.
  double latitude;

  /// WGS84 longitude coordinate.
  double longitude;

  /// Civic resolution status (separate from action verification status).
  _i3t1s138.IssueStatus status;

  /// Optional responsible municipal or community body assigned to resolve it.
  String? assignedBody;

  /// Submission timestamp (UTC).
  DateTime createdAt;

  /// Last status or detail update timestamp (UTC).
  DateTime updatedAt;

  /// Optional timestamp when status became resolved (UTC).
  DateTime? resolvedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [IssueReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  IssueReport copyWith({
    int? id,
    int? reporterUserId,
    int? neighborhoodId,
    String? category,
    String? title,
    String? description,
    String? photoRef,
    double? latitude,
    double? longitude,
    _i3t1s138.IssueStatus? status,
    String? assignedBody,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IssueReport',
      if (id != null) 'id': id,
      'reporterUserId': reporterUserId,
      'neighborhoodId': neighborhoodId,
      'category': category,
      'title': title,
      'description': description,
      if (photoRef != null) 'photoRef': photoRef,
      'latitude': latitude,
      'longitude': longitude,
      'status': status.toJson(),
      if (assignedBody != null) 'assignedBody': assignedBody,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IssueReport',
      if (id != null) 'id': id,
      'reporterUserId': reporterUserId,
      'neighborhoodId': neighborhoodId,
      'category': category,
      'title': title,
      'description': description,
      if (photoRef != null) 'photoRef': photoRef,
      'latitude': latitude,
      'longitude': longitude,
      'status': status.toJson(),
      if (assignedBody != null) 'assignedBody': assignedBody,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  static IssueReportInclude include() {
    return IssueReportInclude._();
  }

  static IssueReportIncludeList includeList({
    _is.WhereExpressionBuilder<IssueReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IssueReportTable>? orderBy,
    _is.OrderByListBuilder<IssueReportTable>? orderByList,
    IssueReportInclude? include,
  }) {
    return IssueReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IssueReport.t),
      orderByList: orderByList?.call(IssueReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IssueReportImpl extends IssueReport {
  _IssueReportImpl({
    int? id,
    required int reporterUserId,
    required int neighborhoodId,
    required String category,
    required String title,
    required String description,
    String? photoRef,
    required double latitude,
    required double longitude,
    required _i3t1s138.IssueStatus status,
    String? assignedBody,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         reporterUserId: reporterUserId,
         neighborhoodId: neighborhoodId,
         category: category,
         title: title,
         description: description,
         photoRef: photoRef,
         latitude: latitude,
         longitude: longitude,
         status: status,
         assignedBody: assignedBody,
         createdAt: createdAt,
         updatedAt: updatedAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [IssueReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  IssueReport copyWith({
    Object? id = _Undefined,
    int? reporterUserId,
    int? neighborhoodId,
    String? category,
    String? title,
    String? description,
    Object? photoRef = _Undefined,
    double? latitude,
    double? longitude,
    _i3t1s138.IssueStatus? status,
    Object? assignedBody = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  }) {
    return IssueReport(
      id: id is int? ? id : this.id,
      reporterUserId: reporterUserId ?? this.reporterUserId,
      neighborhoodId: neighborhoodId ?? this.neighborhoodId,
      category: category ?? this.category,
      title: title ?? this.title,
      description: description ?? this.description,
      photoRef: photoRef is String? ? photoRef : this.photoRef,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      status: status ?? this.status,
      assignedBody: assignedBody is String? ? assignedBody : this.assignedBody,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}

class IssueReportUpdateTable extends _is.UpdateTable<IssueReportTable> {
  IssueReportUpdateTable(super.table);

  _is.ColumnValue<int, int> reporterUserId(int value) => _is.ColumnValue(
    table.reporterUserId,
    value,
  );

  _is.ColumnValue<int, int> neighborhoodId(int value) => _is.ColumnValue(
    table.neighborhoodId,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> photoRef(String? value) => _is.ColumnValue(
    table.photoRef,
    value,
  );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<_i3t1s138.IssueStatus, _i3t1s138.IssueStatus> status(
    _i3t1s138.IssueStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> assignedBody(String? value) =>
      _is.ColumnValue(
        table.assignedBody,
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

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );
}

class IssueReportTable extends _is.Table<int?> {
  IssueReportTable({super.tableRelation}) : super(tableName: 'issue_report') {
    updateTable = IssueReportUpdateTable(this);
    reporterUserId = _is.ColumnInt(
      'reporterUserId',
      this,
    );
    neighborhoodId = _is.ColumnInt(
      'neighborhoodId',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    photoRef = _is.ColumnString(
      'photoRef',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    assignedBody = _is.ColumnString(
      'assignedBody',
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
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
  }

  late final IssueReportUpdateTable updateTable;

  /// Resident who submitted this issue report.
  late final _is.ColumnInt reporterUserId;

  /// Neighbourhood where the issue is located.
  late final _is.ColumnInt neighborhoodId;

  /// Issue category (e.g. waste, drainage, lighting, greenery, road).
  late final _is.ColumnString category;

  /// Short summary title.
  late final _is.ColumnString title;

  /// Detailed description of the issue.
  late final _is.ColumnString description;

  /// Optional object-storage key or URL for the issue photo (never raw bytes).
  late final _is.ColumnString photoRef;

  /// WGS84 latitude coordinate.
  late final _is.ColumnDouble latitude;

  /// WGS84 longitude coordinate.
  late final _is.ColumnDouble longitude;

  /// Civic resolution status (separate from action verification status).
  late final _is.ColumnEnum<_i3t1s138.IssueStatus> status;

  /// Optional responsible municipal or community body assigned to resolve it.
  late final _is.ColumnString assignedBody;

  /// Submission timestamp (UTC).
  late final _is.ColumnDateTime createdAt;

  /// Last status or detail update timestamp (UTC).
  late final _is.ColumnDateTime updatedAt;

  /// Optional timestamp when status became resolved (UTC).
  late final _is.ColumnDateTime resolvedAt;

  @override
  List<_is.Column> get columns => [
    id,
    reporterUserId,
    neighborhoodId,
    category,
    title,
    description,
    photoRef,
    latitude,
    longitude,
    status,
    assignedBody,
    createdAt,
    updatedAt,
    resolvedAt,
  ];
}

class IssueReportInclude extends _is.IncludeObject {
  IssueReportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => IssueReport.t;
}

class IssueReportIncludeList extends _is.IncludeList {
  IssueReportIncludeList._({
    _is.WhereExpressionBuilder<IssueReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(IssueReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => IssueReport.t;
}

class IssueReportRepository {
  const IssueReportRepository._();

  /// Returns a list of [IssueReport]s matching the given query parameters.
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
  Future<List<IssueReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IssueReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IssueReportTable>? orderBy,
    _is.OrderByListBuilder<IssueReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<IssueReport>(
      where: where?.call(IssueReport.t),
      orderBy: orderBy?.call(IssueReport.t),
      orderByList: orderByList?.call(IssueReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [IssueReport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `IssueReport.t`.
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
  _ida.Stream<List<IssueReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IssueReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IssueReportTable>? orderBy,
    _is.OrderByListBuilder<IssueReportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<IssueReport>(
      where: where?.call(IssueReport.t),
      orderBy: orderBy?.call(IssueReport.t),
      orderByList: orderByList?.call(IssueReport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [IssueReport] matching the given query parameters.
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
  Future<IssueReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IssueReportTable>? where,
    int? offset,
    _is.OrderByBuilder<IssueReportTable>? orderBy,
    _is.OrderByListBuilder<IssueReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<IssueReport>(
      where: where?.call(IssueReport.t),
      orderBy: orderBy?.call(IssueReport.t),
      orderByList: orderByList?.call(IssueReport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [IssueReport] by its [id] or null if no such row exists.
  Future<IssueReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<IssueReport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [IssueReport]s in the list and returns the inserted rows.
  ///
  /// The returned [IssueReport]s will have their `id` fields set.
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
  Future<List<IssueReport>> insert(
    _is.DatabaseSession session,
    List<IssueReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<IssueReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [IssueReport] and returns the inserted row.
  ///
  /// The returned [IssueReport] will have its `id` field set.
  Future<IssueReport> insertRow(
    _is.DatabaseSession session,
    IssueReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<IssueReport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [IssueReport]s in the list and returns the resulting rows.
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
  /// The returned [IssueReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IssueReport>> upsert(
    _is.DatabaseSession session,
    List<IssueReport> rows, {
    required _is.ColumnSelections<IssueReportTable> conflictColumns,
    _is.ColumnSelections<IssueReportTable>? updateColumns,
    _is.WhereExpressionBuilder<IssueReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<IssueReport>(
      rows,
      conflictColumns: conflictColumns(IssueReport.t),
      updateColumns: updateColumns?.call(IssueReport.t),
      updateWhere: updateWhere?.call(IssueReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [IssueReport] and returns the resulting row.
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
  /// The returned [IssueReport] will have its `id` field set.
  Future<IssueReport?> upsertRow(
    _is.DatabaseSession session,
    IssueReport row, {
    required _is.ColumnSelections<IssueReportTable> conflictColumns,
    _is.ColumnSelections<IssueReportTable>? updateColumns,
    _is.WhereExpressionBuilder<IssueReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<IssueReport>(
      row,
      conflictColumns: conflictColumns(IssueReport.t),
      updateColumns: updateColumns?.call(IssueReport.t),
      updateWhere: updateWhere?.call(IssueReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [IssueReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IssueReport>> update(
    _is.DatabaseSession session,
    List<IssueReport> rows, {
    _is.ColumnSelections<IssueReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<IssueReport>(
      rows,
      columns: columns?.call(IssueReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [IssueReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<IssueReport> updateRow(
    _is.DatabaseSession session,
    IssueReport row, {
    _is.ColumnSelections<IssueReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<IssueReport>(
      row,
      columns: columns?.call(IssueReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [IssueReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<IssueReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<IssueReportUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<IssueReport>(
      id,
      columnValues: columnValues(IssueReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [IssueReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<IssueReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<IssueReportUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<IssueReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IssueReportTable>? orderBy,
    _is.OrderByListBuilder<IssueReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<IssueReport>(
      columnValues: columnValues(IssueReport.t.updateTable),
      where: where(IssueReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(IssueReport.t),
      orderByList: orderByList?.call(IssueReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [IssueReport]s in the list and returns the deleted rows.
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
  Future<List<IssueReport>> delete(
    _is.DatabaseSession session,
    List<IssueReport> rows, {
    _is.OrderByBuilder<IssueReportTable>? orderBy,
    _is.OrderByListBuilder<IssueReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<IssueReport>(
      rows,
      orderBy: orderBy?.call(IssueReport.t),
      orderByList: orderByList?.call(IssueReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [IssueReport].
  Future<IssueReport> deleteRow(
    _is.DatabaseSession session,
    IssueReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<IssueReport>(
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
  Future<List<IssueReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IssueReportTable> where,
    _is.OrderByBuilder<IssueReportTable>? orderBy,
    _is.OrderByListBuilder<IssueReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<IssueReport>(
      where: where(IssueReport.t),
      orderBy: orderBy?.call(IssueReport.t),
      orderByList: orderByList?.call(IssueReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IssueReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<IssueReport>(
      where: where?.call(IssueReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [IssueReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IssueReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<IssueReport>(
      where: where(IssueReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
