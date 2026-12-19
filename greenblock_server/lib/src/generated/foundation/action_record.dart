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
import '../foundation/action_verification_status.dart' as _ihawtf26;

/// Submitted sustainability action awaiting or completing verification.
abstract class ActionRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ActionRecord._({
    this.id,
    required this.userId,
    required this.neighborhoodId,
    required this.actionType,
    this.missionId,
    this.issueReportId,
    this.eventRef,
    this.photoRef,
    this.latitude,
    this.longitude,
    this.note,
    required this.submittedAt,
    required this.verificationStatus,
    this.verifiedAt,
    this.verifiedBy,
    this.rejectionReason,
  });

  factory ActionRecord({
    int? id,
    required int userId,
    required int neighborhoodId,
    required String actionType,
    int? missionId,
    int? issueReportId,
    String? eventRef,
    String? photoRef,
    double? latitude,
    double? longitude,
    String? note,
    required DateTime submittedAt,
    required _ihawtf26.ActionVerificationStatus verificationStatus,
    DateTime? verifiedAt,
    String? verifiedBy,
    String? rejectionReason,
  }) = _ActionRecordImpl;

  factory ActionRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActionRecord(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      neighborhoodId: jsonSerialization['neighborhoodId'] as int,
      actionType: jsonSerialization['actionType'] as String,
      missionId: jsonSerialization['missionId'] as int?,
      issueReportId: jsonSerialization['issueReportId'] as int?,
      eventRef: jsonSerialization['eventRef'] as String?,
      photoRef: jsonSerialization['photoRef'] as String?,
      latitude: (jsonSerialization['latitude'] as num?)?.toDouble(),
      longitude: (jsonSerialization['longitude'] as num?)?.toDouble(),
      note: jsonSerialization['note'] as String?,
      submittedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['submittedAt'],
      ),
      verificationStatus: _ihawtf26.ActionVerificationStatus.fromJson(
        (jsonSerialization['verificationStatus'] as String),
      ),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['verifiedAt']),
      verifiedBy: jsonSerialization['verifiedBy'] as String?,
      rejectionReason: jsonSerialization['rejectionReason'] as String?,
    );
  }

  static final t = ActionRecordTable();

  static const db = ActionRecordRepository._();

  @override
  int? id;

  /// Resident who performed the action.
  int userId;

  /// Neighbourhood credited when the action is verified.
  int neighborhoodId;

  /// Action type key (e.g. waste_segregation, litter_cleanup, tree_planting, cycling_commute).
  String actionType;

  /// Optional link to an existing mission catalog row.
  int? missionId;

  /// Optional link to a civic issue report.
  int? issueReportId;

  /// Optional reference to a future Events module identifier.
  String? eventRef;

  /// Optional object-storage key or URL for proof photo (never raw bytes).
  String? photoRef;

  /// Optional WGS84 latitude coordinate.
  double? latitude;

  /// Optional WGS84 longitude coordinate.
  double? longitude;

  /// Optional resident reflection note.
  String? note;

  /// Submission timestamp (UTC).
  DateTime submittedAt;

  /// Verification status (separate from IssueStatus).
  _ihawtf26.ActionVerificationStatus verificationStatus;

  /// Timestamp when verification decision was recorded (UTC).
  DateTime? verifiedAt;

  /// Identifier of the moderator or backend verifier.
  String? verifiedBy;

  /// Optional reason when verificationStatus is rejected.
  String? rejectionReason;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ActionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ActionRecord copyWith({
    int? id,
    int? userId,
    int? neighborhoodId,
    String? actionType,
    int? missionId,
    int? issueReportId,
    String? eventRef,
    String? photoRef,
    double? latitude,
    double? longitude,
    String? note,
    DateTime? submittedAt,
    _ihawtf26.ActionVerificationStatus? verificationStatus,
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    String? verifiedBy,
    String? rejectionReason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActionRecord',
      if (id != null) 'id': id,
      'userId': userId,
      'neighborhoodId': neighborhoodId,
      'actionType': actionType,
      if (missionId != null) 'missionId': missionId,
      if (issueReportId != null) 'issueReportId': issueReportId,
      if (eventRef != null) 'eventRef': eventRef,
      if (photoRef != null) 'photoRef': photoRef,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (note != null) 'note': note,
      'submittedAt': submittedAt.toJson(),
      'verificationStatus': verificationStatus.toJson(),
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      if (verifiedBy != null) 'verifiedBy': verifiedBy,
      if (rejectionReason != null) 'rejectionReason': rejectionReason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActionRecord',
      if (id != null) 'id': id,
      'userId': userId,
      'neighborhoodId': neighborhoodId,
      'actionType': actionType,
      if (missionId != null) 'missionId': missionId,
      if (issueReportId != null) 'issueReportId': issueReportId,
      if (eventRef != null) 'eventRef': eventRef,
      if (photoRef != null) 'photoRef': photoRef,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (note != null) 'note': note,
      'submittedAt': submittedAt.toJson(),
      'verificationStatus': verificationStatus.toJson(),
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      if (verifiedBy != null) 'verifiedBy': verifiedBy,
      if (rejectionReason != null) 'rejectionReason': rejectionReason,
    };
  }

  static ActionRecordInclude include() {
    return ActionRecordInclude._();
  }

  static ActionRecordIncludeList includeList({
    _is.WhereExpressionBuilder<ActionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionRecordTable>? orderBy,
    _is.OrderByListBuilder<ActionRecordTable>? orderByList,
    ActionRecordInclude? include,
  }) {
    return ActionRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActionRecord.t),
      orderByList: orderByList?.call(ActionRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActionRecordImpl extends ActionRecord {
  _ActionRecordImpl({
    int? id,
    required int userId,
    required int neighborhoodId,
    required String actionType,
    int? missionId,
    int? issueReportId,
    String? eventRef,
    String? photoRef,
    double? latitude,
    double? longitude,
    String? note,
    required DateTime submittedAt,
    required _ihawtf26.ActionVerificationStatus verificationStatus,
    DateTime? verifiedAt,
    String? verifiedBy,
    String? rejectionReason,
  }) : super._(
         id: id,
         userId: userId,
         neighborhoodId: neighborhoodId,
         actionType: actionType,
         missionId: missionId,
         issueReportId: issueReportId,
         eventRef: eventRef,
         photoRef: photoRef,
         latitude: latitude,
         longitude: longitude,
         note: note,
         submittedAt: submittedAt,
         verificationStatus: verificationStatus,
         verifiedAt: verifiedAt,
         verifiedBy: verifiedBy,
         rejectionReason: rejectionReason,
       );

  /// Returns a shallow copy of this [ActionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ActionRecord copyWith({
    Object? id = _Undefined,
    int? userId,
    int? neighborhoodId,
    String? actionType,
    Object? missionId = _Undefined,
    Object? issueReportId = _Undefined,
    Object? eventRef = _Undefined,
    Object? photoRef = _Undefined,
    Object? latitude = _Undefined,
    Object? longitude = _Undefined,
    Object? note = _Undefined,
    DateTime? submittedAt,
    _ihawtf26.ActionVerificationStatus? verificationStatus,
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    Object? verifiedBy = _Undefined,
    Object? rejectionReason = _Undefined,
  }) {
    return ActionRecord(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      neighborhoodId: neighborhoodId ?? this.neighborhoodId,
      actionType: actionType ?? this.actionType,
      missionId: missionId is int? ? missionId : this.missionId,
      issueReportId: issueReportId is int? ? issueReportId : this.issueReportId,
      eventRef: eventRef is String? ? eventRef : this.eventRef,
      photoRef: photoRef is String? ? photoRef : this.photoRef,
      latitude: latitude is double? ? latitude : this.latitude,
      longitude: longitude is double? ? longitude : this.longitude,
      note: note is String? ? note : this.note,
      submittedAt: submittedAt ?? this.submittedAt,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verifiedAt: verifiedAt is _is.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      verifiedBy: verifiedBy is String? ? verifiedBy : this.verifiedBy,
      rejectionReason: rejectionReason is String?
          ? rejectionReason
          : this.rejectionReason,
    );
  }
}

class ActionRecordUpdateTable extends _is.UpdateTable<ActionRecordTable> {
  ActionRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> neighborhoodId(int value) => _is.ColumnValue(
    table.neighborhoodId,
    value,
  );

  _is.ColumnValue<String, String> actionType(String value) => _is.ColumnValue(
    table.actionType,
    value,
  );

  _is.ColumnValue<int, int> missionId(int? value) => _is.ColumnValue(
    table.missionId,
    value,
  );

  _is.ColumnValue<int, int> issueReportId(int? value) => _is.ColumnValue(
    table.issueReportId,
    value,
  );

  _is.ColumnValue<String, String> eventRef(String? value) => _is.ColumnValue(
    table.eventRef,
    value,
  );

  _is.ColumnValue<String, String> photoRef(String? value) => _is.ColumnValue(
    table.photoRef,
    value,
  );

  _is.ColumnValue<double, double> latitude(double? value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double? value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime value) =>
      _is.ColumnValue(
        table.submittedAt,
        value,
      );

  _is.ColumnValue<
    _ihawtf26.ActionVerificationStatus,
    _ihawtf26.ActionVerificationStatus
  >
  verificationStatus(_ihawtf26.ActionVerificationStatus value) =>
      _is.ColumnValue(
        table.verificationStatus,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime? value) =>
      _is.ColumnValue(
        table.verifiedAt,
        value,
      );

  _is.ColumnValue<String, String> verifiedBy(String? value) => _is.ColumnValue(
    table.verifiedBy,
    value,
  );

  _is.ColumnValue<String, String> rejectionReason(String? value) =>
      _is.ColumnValue(
        table.rejectionReason,
        value,
      );
}

class ActionRecordTable extends _is.Table<int?> {
  ActionRecordTable({super.tableRelation}) : super(tableName: 'action_record') {
    updateTable = ActionRecordUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    neighborhoodId = _is.ColumnInt(
      'neighborhoodId',
      this,
    );
    actionType = _is.ColumnString(
      'actionType',
      this,
    );
    missionId = _is.ColumnInt(
      'missionId',
      this,
    );
    issueReportId = _is.ColumnInt(
      'issueReportId',
      this,
    );
    eventRef = _is.ColumnString(
      'eventRef',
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
    note = _is.ColumnString(
      'note',
      this,
    );
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
      this,
    );
    verificationStatus = _is.ColumnEnum(
      'verificationStatus',
      this,
      _is.EnumSerialization.byName,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
    );
    verifiedBy = _is.ColumnString(
      'verifiedBy',
      this,
    );
    rejectionReason = _is.ColumnString(
      'rejectionReason',
      this,
    );
  }

  late final ActionRecordUpdateTable updateTable;

  /// Resident who performed the action.
  late final _is.ColumnInt userId;

  /// Neighbourhood credited when the action is verified.
  late final _is.ColumnInt neighborhoodId;

  /// Action type key (e.g. waste_segregation, litter_cleanup, tree_planting, cycling_commute).
  late final _is.ColumnString actionType;

  /// Optional link to an existing mission catalog row.
  late final _is.ColumnInt missionId;

  /// Optional link to a civic issue report.
  late final _is.ColumnInt issueReportId;

  /// Optional reference to a future Events module identifier.
  late final _is.ColumnString eventRef;

  /// Optional object-storage key or URL for proof photo (never raw bytes).
  late final _is.ColumnString photoRef;

  /// Optional WGS84 latitude coordinate.
  late final _is.ColumnDouble latitude;

  /// Optional WGS84 longitude coordinate.
  late final _is.ColumnDouble longitude;

  /// Optional resident reflection note.
  late final _is.ColumnString note;

  /// Submission timestamp (UTC).
  late final _is.ColumnDateTime submittedAt;

  /// Verification status (separate from IssueStatus).
  late final _is.ColumnEnum<_ihawtf26.ActionVerificationStatus>
  verificationStatus;

  /// Timestamp when verification decision was recorded (UTC).
  late final _is.ColumnDateTime verifiedAt;

  /// Identifier of the moderator or backend verifier.
  late final _is.ColumnString verifiedBy;

  /// Optional reason when verificationStatus is rejected.
  late final _is.ColumnString rejectionReason;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    neighborhoodId,
    actionType,
    missionId,
    issueReportId,
    eventRef,
    photoRef,
    latitude,
    longitude,
    note,
    submittedAt,
    verificationStatus,
    verifiedAt,
    verifiedBy,
    rejectionReason,
  ];
}

class ActionRecordInclude extends _is.IncludeObject {
  ActionRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ActionRecord.t;
}

class ActionRecordIncludeList extends _is.IncludeList {
  ActionRecordIncludeList._({
    _is.WhereExpressionBuilder<ActionRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ActionRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ActionRecord.t;
}

class ActionRecordRepository {
  const ActionRecordRepository._();

  /// Returns a list of [ActionRecord]s matching the given query parameters.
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
  Future<List<ActionRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionRecordTable>? orderBy,
    _is.OrderByListBuilder<ActionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ActionRecord>(
      where: where?.call(ActionRecord.t),
      orderBy: orderBy?.call(ActionRecord.t),
      orderByList: orderByList?.call(ActionRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ActionRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ActionRecord.t`.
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
  _ida.Stream<List<ActionRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionRecordTable>? orderBy,
    _is.OrderByListBuilder<ActionRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ActionRecord>(
      where: where?.call(ActionRecord.t),
      orderBy: orderBy?.call(ActionRecord.t),
      orderByList: orderByList?.call(ActionRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ActionRecord] matching the given query parameters.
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
  Future<ActionRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<ActionRecordTable>? orderBy,
    _is.OrderByListBuilder<ActionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ActionRecord>(
      where: where?.call(ActionRecord.t),
      orderBy: orderBy?.call(ActionRecord.t),
      orderByList: orderByList?.call(ActionRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ActionRecord] by its [id] or null if no such row exists.
  Future<ActionRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ActionRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ActionRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [ActionRecord]s will have their `id` fields set.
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
  Future<List<ActionRecord>> insert(
    _is.DatabaseSession session,
    List<ActionRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ActionRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ActionRecord] and returns the inserted row.
  ///
  /// The returned [ActionRecord] will have its `id` field set.
  Future<ActionRecord> insertRow(
    _is.DatabaseSession session,
    ActionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ActionRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ActionRecord]s in the list and returns the resulting rows.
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
  /// The returned [ActionRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionRecord>> upsert(
    _is.DatabaseSession session,
    List<ActionRecord> rows, {
    required _is.ColumnSelections<ActionRecordTable> conflictColumns,
    _is.ColumnSelections<ActionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ActionRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ActionRecord>(
      rows,
      conflictColumns: conflictColumns(ActionRecord.t),
      updateColumns: updateColumns?.call(ActionRecord.t),
      updateWhere: updateWhere?.call(ActionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ActionRecord] and returns the resulting row.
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
  /// The returned [ActionRecord] will have its `id` field set.
  Future<ActionRecord?> upsertRow(
    _is.DatabaseSession session,
    ActionRecord row, {
    required _is.ColumnSelections<ActionRecordTable> conflictColumns,
    _is.ColumnSelections<ActionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ActionRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ActionRecord>(
      row,
      conflictColumns: conflictColumns(ActionRecord.t),
      updateColumns: updateColumns?.call(ActionRecord.t),
      updateWhere: updateWhere?.call(ActionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [ActionRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionRecord>> update(
    _is.DatabaseSession session,
    List<ActionRecord> rows, {
    _is.ColumnSelections<ActionRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ActionRecord>(
      rows,
      columns: columns?.call(ActionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ActionRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ActionRecord> updateRow(
    _is.DatabaseSession session,
    ActionRecord row, {
    _is.ColumnSelections<ActionRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ActionRecord>(
      row,
      columns: columns?.call(ActionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ActionRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ActionRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ActionRecordUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ActionRecord>(
      id,
      columnValues: columnValues(ActionRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ActionRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ActionRecordUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ActionRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionRecordTable>? orderBy,
    _is.OrderByListBuilder<ActionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ActionRecord>(
      columnValues: columnValues(ActionRecord.t.updateTable),
      where: where(ActionRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActionRecord.t),
      orderByList: orderByList?.call(ActionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ActionRecord]s in the list and returns the deleted rows.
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
  Future<List<ActionRecord>> delete(
    _is.DatabaseSession session,
    List<ActionRecord> rows, {
    _is.OrderByBuilder<ActionRecordTable>? orderBy,
    _is.OrderByListBuilder<ActionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ActionRecord>(
      rows,
      orderBy: orderBy?.call(ActionRecord.t),
      orderByList: orderByList?.call(ActionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ActionRecord].
  Future<ActionRecord> deleteRow(
    _is.DatabaseSession session,
    ActionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ActionRecord>(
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
  Future<List<ActionRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ActionRecordTable> where,
    _is.OrderByBuilder<ActionRecordTable>? orderBy,
    _is.OrderByListBuilder<ActionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ActionRecord>(
      where: where(ActionRecord.t),
      orderBy: orderBy?.call(ActionRecord.t),
      orderByList: orderByList?.call(ActionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ActionRecord>(
      where: where?.call(ActionRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ActionRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ActionRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ActionRecord>(
      where: where(ActionRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
