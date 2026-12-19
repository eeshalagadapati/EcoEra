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

/// A neighbourhood participating in the sustainability platform.
abstract class Neighborhood
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Neighborhood._({
    this.id,
    required this.slug,
    required this.name,
    this.wardOrBlock,
    this.city,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Neighborhood({
    int? id,
    required String slug,
    required String name,
    String? wardOrBlock,
    String? city,
    required bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _NeighborhoodImpl;

  factory Neighborhood.fromJson(Map<String, dynamic> jsonSerialization) {
    return Neighborhood(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      wardOrBlock: jsonSerialization['wardOrBlock'] as String?,
      city: jsonSerialization['city'] as String?,
      isActive: _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = NeighborhoodTable();

  static const db = NeighborhoodRepository._();

  @override
  int? id;

  /// Stable URL-safe identifier used for idempotent reference seeding.
  String slug;

  /// Display name of the neighbourhood.
  String name;

  /// Optional municipal ward, zone, or block identifier.
  String? wardOrBlock;

  /// Optional city or locality label.
  String? city;

  /// Whether this neighbourhood is currently active.
  bool isActive;

  /// Creation timestamp (UTC).
  DateTime createdAt;

  /// Last update timestamp (UTC).
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Neighborhood]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Neighborhood copyWith({
    int? id,
    String? slug,
    String? name,
    String? wardOrBlock,
    String? city,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Neighborhood',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      if (wardOrBlock != null) 'wardOrBlock': wardOrBlock,
      if (city != null) 'city': city,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Neighborhood',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      if (wardOrBlock != null) 'wardOrBlock': wardOrBlock,
      if (city != null) 'city': city,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static NeighborhoodInclude include() {
    return NeighborhoodInclude._();
  }

  static NeighborhoodIncludeList includeList({
    _is.WhereExpressionBuilder<NeighborhoodTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborhoodTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodTable>? orderByList,
    NeighborhoodInclude? include,
  }) {
    return NeighborhoodIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Neighborhood.t),
      orderByList: orderByList?.call(Neighborhood.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NeighborhoodImpl extends Neighborhood {
  _NeighborhoodImpl({
    int? id,
    required String slug,
    required String name,
    String? wardOrBlock,
    String? city,
    required bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         wardOrBlock: wardOrBlock,
         city: city,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Neighborhood]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Neighborhood copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    Object? wardOrBlock = _Undefined,
    Object? city = _Undefined,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Neighborhood(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      wardOrBlock: wardOrBlock is String? ? wardOrBlock : this.wardOrBlock,
      city: city is String? ? city : this.city,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class NeighborhoodUpdateTable extends _is.UpdateTable<NeighborhoodTable> {
  NeighborhoodUpdateTable(super.table);

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> wardOrBlock(String? value) => _is.ColumnValue(
    table.wardOrBlock,
    value,
  );

  _is.ColumnValue<String, String> city(String? value) => _is.ColumnValue(
    table.city,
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

class NeighborhoodTable extends _is.Table<int?> {
  NeighborhoodTable({super.tableRelation}) : super(tableName: 'neighborhood') {
    updateTable = NeighborhoodUpdateTable(this);
    slug = _is.ColumnString(
      'slug',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    wardOrBlock = _is.ColumnString(
      'wardOrBlock',
      this,
    );
    city = _is.ColumnString(
      'city',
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

  late final NeighborhoodUpdateTable updateTable;

  /// Stable URL-safe identifier used for idempotent reference seeding.
  late final _is.ColumnString slug;

  /// Display name of the neighbourhood.
  late final _is.ColumnString name;

  /// Optional municipal ward, zone, or block identifier.
  late final _is.ColumnString wardOrBlock;

  /// Optional city or locality label.
  late final _is.ColumnString city;

  /// Whether this neighbourhood is currently active.
  late final _is.ColumnBool isActive;

  /// Creation timestamp (UTC).
  late final _is.ColumnDateTime createdAt;

  /// Last update timestamp (UTC).
  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    slug,
    name,
    wardOrBlock,
    city,
    isActive,
    createdAt,
    updatedAt,
  ];
}

class NeighborhoodInclude extends _is.IncludeObject {
  NeighborhoodInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Neighborhood.t;
}

class NeighborhoodIncludeList extends _is.IncludeList {
  NeighborhoodIncludeList._({
    _is.WhereExpressionBuilder<NeighborhoodTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Neighborhood.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Neighborhood.t;
}

class NeighborhoodRepository {
  const NeighborhoodRepository._();

  /// Returns a list of [Neighborhood]s matching the given query parameters.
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
  Future<List<Neighborhood>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborhoodTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborhoodTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Neighborhood>(
      where: where?.call(Neighborhood.t),
      orderBy: orderBy?.call(Neighborhood.t),
      orderByList: orderByList?.call(Neighborhood.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Neighborhood]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Neighborhood.t`.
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
  _ida.Stream<List<Neighborhood>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborhoodTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborhoodTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Neighborhood>(
      where: where?.call(Neighborhood.t),
      orderBy: orderBy?.call(Neighborhood.t),
      orderByList: orderByList?.call(Neighborhood.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Neighborhood] matching the given query parameters.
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
  Future<Neighborhood?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborhoodTable>? where,
    int? offset,
    _is.OrderByBuilder<NeighborhoodTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Neighborhood>(
      where: where?.call(Neighborhood.t),
      orderBy: orderBy?.call(Neighborhood.t),
      orderByList: orderByList?.call(Neighborhood.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Neighborhood] by its [id] or null if no such row exists.
  Future<Neighborhood?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Neighborhood>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Neighborhood]s in the list and returns the inserted rows.
  ///
  /// The returned [Neighborhood]s will have their `id` fields set.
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
  Future<List<Neighborhood>> insert(
    _is.DatabaseSession session,
    List<Neighborhood> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Neighborhood>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Neighborhood] and returns the inserted row.
  ///
  /// The returned [Neighborhood] will have its `id` field set.
  Future<Neighborhood> insertRow(
    _is.DatabaseSession session,
    Neighborhood row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Neighborhood>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Neighborhood]s in the list and returns the resulting rows.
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
  /// The returned [Neighborhood]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Neighborhood>> upsert(
    _is.DatabaseSession session,
    List<Neighborhood> rows, {
    required _is.ColumnSelections<NeighborhoodTable> conflictColumns,
    _is.ColumnSelections<NeighborhoodTable>? updateColumns,
    _is.WhereExpressionBuilder<NeighborhoodTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Neighborhood>(
      rows,
      conflictColumns: conflictColumns(Neighborhood.t),
      updateColumns: updateColumns?.call(Neighborhood.t),
      updateWhere: updateWhere?.call(Neighborhood.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Neighborhood] and returns the resulting row.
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
  /// The returned [Neighborhood] will have its `id` field set.
  Future<Neighborhood?> upsertRow(
    _is.DatabaseSession session,
    Neighborhood row, {
    required _is.ColumnSelections<NeighborhoodTable> conflictColumns,
    _is.ColumnSelections<NeighborhoodTable>? updateColumns,
    _is.WhereExpressionBuilder<NeighborhoodTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Neighborhood>(
      row,
      conflictColumns: conflictColumns(Neighborhood.t),
      updateColumns: updateColumns?.call(Neighborhood.t),
      updateWhere: updateWhere?.call(Neighborhood.t),
      transaction: transaction,
    );
  }

  /// Updates all [Neighborhood]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Neighborhood>> update(
    _is.DatabaseSession session,
    List<Neighborhood> rows, {
    _is.ColumnSelections<NeighborhoodTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Neighborhood>(
      rows,
      columns: columns?.call(Neighborhood.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Neighborhood]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Neighborhood> updateRow(
    _is.DatabaseSession session,
    Neighborhood row, {
    _is.ColumnSelections<NeighborhoodTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Neighborhood>(
      row,
      columns: columns?.call(Neighborhood.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Neighborhood] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Neighborhood?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NeighborhoodUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Neighborhood>(
      id,
      columnValues: columnValues(Neighborhood.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Neighborhood]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Neighborhood>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NeighborhoodUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<NeighborhoodTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NeighborhoodTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Neighborhood>(
      columnValues: columnValues(Neighborhood.t.updateTable),
      where: where(Neighborhood.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Neighborhood.t),
      orderByList: orderByList?.call(Neighborhood.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Neighborhood]s in the list and returns the deleted rows.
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
  Future<List<Neighborhood>> delete(
    _is.DatabaseSession session,
    List<Neighborhood> rows, {
    _is.OrderByBuilder<NeighborhoodTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Neighborhood>(
      rows,
      orderBy: orderBy?.call(Neighborhood.t),
      orderByList: orderByList?.call(Neighborhood.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Neighborhood].
  Future<Neighborhood> deleteRow(
    _is.DatabaseSession session,
    Neighborhood row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Neighborhood>(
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
  Future<List<Neighborhood>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NeighborhoodTable> where,
    _is.OrderByBuilder<NeighborhoodTable>? orderBy,
    _is.OrderByListBuilder<NeighborhoodTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Neighborhood>(
      where: where(Neighborhood.t),
      orderBy: orderBy?.call(Neighborhood.t),
      orderByList: orderByList?.call(Neighborhood.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NeighborhoodTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Neighborhood>(
      where: where?.call(Neighborhood.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Neighborhood] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NeighborhoodTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Neighborhood>(
      where: where(Neighborhood.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
