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
import '../issues/issue_category.dart' as _ikrlj2pm;
import '../issues/issue_priority.dart' as _i19wmwkf;
import '../issues/issue_status.dart' as _ib37fu8q;

/// Persisted environmental issue report submitted by a resident.
abstract class EnvironmentalIssue
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  EnvironmentalIssue._({
    this.id,
    required this.complaintId,
    required this.userId,
    required this.clientRequestId,
    required this.issueName,
    required this.category,
    required this.description,
    required this.priority,
    required this.suggestedPriority,
    required this.latitude,
    required this.longitude,
    required this.locationAccuracy,
    required this.locationCapturedAt,
    required this.originalLatitude,
    required this.originalLongitude,
    required this.village,
    required this.mandal,
    required this.district,
    required this.state,
    required this.pinCode,
    required this.nearbyAddress,
    this.landmark,
    required this.locationManuallyCorrected,
    required this.photoUrl,
    required this.photoStoragePath,
    required this.status,
    this.slaDueAt,
    this.resolvedAt,
    this.verifiedAt,
    this.closedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory EnvironmentalIssue({
    int? id,
    required String complaintId,
    required int userId,
    required String clientRequestId,
    required String issueName,
    required _ikrlj2pm.IssueCategory category,
    required String description,
    required _i19wmwkf.IssuePriority priority,
    required _i19wmwkf.IssuePriority suggestedPriority,
    required double latitude,
    required double longitude,
    required double locationAccuracy,
    required DateTime locationCapturedAt,
    required double originalLatitude,
    required double originalLongitude,
    required String village,
    required String mandal,
    required String district,
    required String state,
    required String pinCode,
    required String nearbyAddress,
    String? landmark,
    required bool locationManuallyCorrected,
    required String photoUrl,
    required String photoStoragePath,
    required _ib37fu8q.EnvironmentalIssueStatus status,
    DateTime? slaDueAt,
    DateTime? resolvedAt,
    DateTime? verifiedAt,
    DateTime? closedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _EnvironmentalIssueImpl;

  factory EnvironmentalIssue.fromJson(Map<String, dynamic> jsonSerialization) {
    return EnvironmentalIssue(
      id: jsonSerialization['id'] as int?,
      complaintId: jsonSerialization['complaintId'] as String,
      userId: jsonSerialization['userId'] as int,
      clientRequestId: jsonSerialization['clientRequestId'] as String,
      issueName: jsonSerialization['issueName'] as String,
      category: _ikrlj2pm.IssueCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      description: jsonSerialization['description'] as String,
      priority: _i19wmwkf.IssuePriority.fromJson(
        (jsonSerialization['priority'] as String),
      ),
      suggestedPriority: _i19wmwkf.IssuePriority.fromJson(
        (jsonSerialization['suggestedPriority'] as String),
      ),
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      locationAccuracy: (jsonSerialization['locationAccuracy'] as num)
          .toDouble(),
      locationCapturedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['locationCapturedAt'],
      ),
      originalLatitude: (jsonSerialization['originalLatitude'] as num)
          .toDouble(),
      originalLongitude: (jsonSerialization['originalLongitude'] as num)
          .toDouble(),
      village: jsonSerialization['village'] as String,
      mandal: jsonSerialization['mandal'] as String,
      district: jsonSerialization['district'] as String,
      state: jsonSerialization['state'] as String,
      pinCode: jsonSerialization['pinCode'] as String,
      nearbyAddress: jsonSerialization['nearbyAddress'] as String,
      landmark: jsonSerialization['landmark'] as String?,
      locationManuallyCorrected: _is.BoolJsonExtension.fromJson(
        jsonSerialization['locationManuallyCorrected'],
      ),
      photoUrl: jsonSerialization['photoUrl'] as String,
      photoStoragePath: jsonSerialization['photoStoragePath'] as String,
      status: _ib37fu8q.EnvironmentalIssueStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      slaDueAt: jsonSerialization['slaDueAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['slaDueAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['verifiedAt']),
      closedAt: jsonSerialization['closedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['closedAt']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = EnvironmentalIssueTable();

  static const db = EnvironmentalIssueRepository._();

  @override
  int? id;

  /// Human-readable unique complaint reference ID (e.g. ECO-2026-000001).
  String complaintId;

  /// Authenticated resident ID from the neighbor table.
  int userId;

  /// Client-generated idempotency key to prevent duplicate submissions.
  String clientRequestId;

  /// Concise title describing the environmental problem.
  String issueName;

  /// Selected environmental issue category.
  _ikrlj2pm.IssueCategory category;

  /// Detailed description provided by the resident.
  String description;

  /// Priority level assigned to the issue.
  _i19wmwkf.IssuePriority priority;

  /// Priority originally suggested for the issue category.
  _i19wmwkf.IssuePriority suggestedPriority;

  /// Active latitude associated with the issue report.
  double latitude;

  /// Active longitude associated with the issue report.
  double longitude;

  /// GPS horizontal accuracy in meters at capture time.
  double locationAccuracy;

  /// Timestamp when GPS coordinates were captured on the device.
  DateTime locationCapturedAt;

  /// Preserved original GPS latitude even if administrative address is corrected.
  double originalLatitude;

  /// Preserved original GPS longitude even if administrative address is corrected.
  double originalLongitude;

  /// Village or locality name.
  String village;

  /// Mandal, taluk, or sub-district name.
  String mandal;

  /// District name.
  String district;

  /// State name.
  String state;

  /// Postal PIN code.
  String pinCode;

  /// Nearby street or formatted address.
  String nearbyAddress;

  /// Optional nearby landmark provided by the resident.
  String? landmark;

  /// Whether the resident manually corrected the reverse-geocoded location.
  bool locationManuallyCorrected;

  /// Public URL of the primary evidence photograph.
  String photoUrl;

  /// Storage path of the primary photograph in Serverpod storage.
  String photoStoragePath;

  /// Current lifecycle status of the complaint.
  _ib37fu8q.EnvironmentalIssueStatus status;

  /// Optional target resolution timestamp based on issue category SLA.
  DateTime? slaDueAt;

  /// Timestamp when resolution evidence was submitted.
  DateTime? resolvedAt;

  /// Timestamp when resolution was confirmed resolved/verified.
  DateTime? verifiedAt;

  /// Timestamp when the complaint was closed.
  DateTime? closedAt;

  /// Timestamp when the issue was created.
  DateTime createdAt;

  /// Timestamp when the issue was last updated.
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [EnvironmentalIssue]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EnvironmentalIssue copyWith({
    int? id,
    String? complaintId,
    int? userId,
    String? clientRequestId,
    String? issueName,
    _ikrlj2pm.IssueCategory? category,
    String? description,
    _i19wmwkf.IssuePriority? priority,
    _i19wmwkf.IssuePriority? suggestedPriority,
    double? latitude,
    double? longitude,
    double? locationAccuracy,
    DateTime? locationCapturedAt,
    double? originalLatitude,
    double? originalLongitude,
    String? village,
    String? mandal,
    String? district,
    String? state,
    String? pinCode,
    String? nearbyAddress,
    String? landmark,
    bool? locationManuallyCorrected,
    String? photoUrl,
    String? photoStoragePath,
    _ib37fu8q.EnvironmentalIssueStatus? status,
    DateTime? slaDueAt = const _is.$UndefinedDateTime(),
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    DateTime? closedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EnvironmentalIssue',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      'userId': userId,
      'clientRequestId': clientRequestId,
      'issueName': issueName,
      'category': category.toJson(),
      'description': description,
      'priority': priority.toJson(),
      'suggestedPriority': suggestedPriority.toJson(),
      'latitude': latitude,
      'longitude': longitude,
      'locationAccuracy': locationAccuracy,
      'locationCapturedAt': locationCapturedAt.toJson(),
      'originalLatitude': originalLatitude,
      'originalLongitude': originalLongitude,
      'village': village,
      'mandal': mandal,
      'district': district,
      'state': state,
      'pinCode': pinCode,
      'nearbyAddress': nearbyAddress,
      if (landmark != null) 'landmark': landmark,
      'locationManuallyCorrected': locationManuallyCorrected,
      'photoUrl': photoUrl,
      'photoStoragePath': photoStoragePath,
      'status': status.toJson(),
      if (slaDueAt != null) 'slaDueAt': slaDueAt?.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EnvironmentalIssue',
      if (id != null) 'id': id,
      'complaintId': complaintId,
      'userId': userId,
      'clientRequestId': clientRequestId,
      'issueName': issueName,
      'category': category.toJson(),
      'description': description,
      'priority': priority.toJson(),
      'suggestedPriority': suggestedPriority.toJson(),
      'latitude': latitude,
      'longitude': longitude,
      'locationAccuracy': locationAccuracy,
      'locationCapturedAt': locationCapturedAt.toJson(),
      'originalLatitude': originalLatitude,
      'originalLongitude': originalLongitude,
      'village': village,
      'mandal': mandal,
      'district': district,
      'state': state,
      'pinCode': pinCode,
      'nearbyAddress': nearbyAddress,
      if (landmark != null) 'landmark': landmark,
      'locationManuallyCorrected': locationManuallyCorrected,
      'photoUrl': photoUrl,
      'photoStoragePath': photoStoragePath,
      'status': status.toJson(),
      if (slaDueAt != null) 'slaDueAt': slaDueAt?.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      if (closedAt != null) 'closedAt': closedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static EnvironmentalIssueInclude include() {
    return EnvironmentalIssueInclude._();
  }

  static EnvironmentalIssueIncludeList includeList({
    _is.WhereExpressionBuilder<EnvironmentalIssueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EnvironmentalIssueTable>? orderBy,
    _is.OrderByListBuilder<EnvironmentalIssueTable>? orderByList,
    EnvironmentalIssueInclude? include,
  }) {
    return EnvironmentalIssueIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EnvironmentalIssue.t),
      orderByList: orderByList?.call(EnvironmentalIssue.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EnvironmentalIssueImpl extends EnvironmentalIssue {
  _EnvironmentalIssueImpl({
    int? id,
    required String complaintId,
    required int userId,
    required String clientRequestId,
    required String issueName,
    required _ikrlj2pm.IssueCategory category,
    required String description,
    required _i19wmwkf.IssuePriority priority,
    required _i19wmwkf.IssuePriority suggestedPriority,
    required double latitude,
    required double longitude,
    required double locationAccuracy,
    required DateTime locationCapturedAt,
    required double originalLatitude,
    required double originalLongitude,
    required String village,
    required String mandal,
    required String district,
    required String state,
    required String pinCode,
    required String nearbyAddress,
    String? landmark,
    required bool locationManuallyCorrected,
    required String photoUrl,
    required String photoStoragePath,
    required _ib37fu8q.EnvironmentalIssueStatus status,
    DateTime? slaDueAt,
    DateTime? resolvedAt,
    DateTime? verifiedAt,
    DateTime? closedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         complaintId: complaintId,
         userId: userId,
         clientRequestId: clientRequestId,
         issueName: issueName,
         category: category,
         description: description,
         priority: priority,
         suggestedPriority: suggestedPriority,
         latitude: latitude,
         longitude: longitude,
         locationAccuracy: locationAccuracy,
         locationCapturedAt: locationCapturedAt,
         originalLatitude: originalLatitude,
         originalLongitude: originalLongitude,
         village: village,
         mandal: mandal,
         district: district,
         state: state,
         pinCode: pinCode,
         nearbyAddress: nearbyAddress,
         landmark: landmark,
         locationManuallyCorrected: locationManuallyCorrected,
         photoUrl: photoUrl,
         photoStoragePath: photoStoragePath,
         status: status,
         slaDueAt: slaDueAt,
         resolvedAt: resolvedAt,
         verifiedAt: verifiedAt,
         closedAt: closedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [EnvironmentalIssue]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  EnvironmentalIssue copyWith({
    Object? id = _Undefined,
    String? complaintId,
    int? userId,
    String? clientRequestId,
    String? issueName,
    _ikrlj2pm.IssueCategory? category,
    String? description,
    _i19wmwkf.IssuePriority? priority,
    _i19wmwkf.IssuePriority? suggestedPriority,
    double? latitude,
    double? longitude,
    double? locationAccuracy,
    DateTime? locationCapturedAt,
    double? originalLatitude,
    double? originalLongitude,
    String? village,
    String? mandal,
    String? district,
    String? state,
    String? pinCode,
    String? nearbyAddress,
    Object? landmark = _Undefined,
    bool? locationManuallyCorrected,
    String? photoUrl,
    String? photoStoragePath,
    _ib37fu8q.EnvironmentalIssueStatus? status,
    DateTime? slaDueAt = const _is.$UndefinedDateTime(),
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    DateTime? closedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EnvironmentalIssue(
      id: id is int? ? id : this.id,
      complaintId: complaintId ?? this.complaintId,
      userId: userId ?? this.userId,
      clientRequestId: clientRequestId ?? this.clientRequestId,
      issueName: issueName ?? this.issueName,
      category: category ?? this.category,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      suggestedPriority: suggestedPriority ?? this.suggestedPriority,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationAccuracy: locationAccuracy ?? this.locationAccuracy,
      locationCapturedAt: locationCapturedAt ?? this.locationCapturedAt,
      originalLatitude: originalLatitude ?? this.originalLatitude,
      originalLongitude: originalLongitude ?? this.originalLongitude,
      village: village ?? this.village,
      mandal: mandal ?? this.mandal,
      district: district ?? this.district,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      nearbyAddress: nearbyAddress ?? this.nearbyAddress,
      landmark: landmark is String? ? landmark : this.landmark,
      locationManuallyCorrected:
          locationManuallyCorrected ?? this.locationManuallyCorrected,
      photoUrl: photoUrl ?? this.photoUrl,
      photoStoragePath: photoStoragePath ?? this.photoStoragePath,
      status: status ?? this.status,
      slaDueAt: slaDueAt is _is.UndefinedSentinel ? this.slaDueAt : slaDueAt,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      verifiedAt: verifiedAt is _is.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      closedAt: closedAt is _is.UndefinedSentinel ? this.closedAt : closedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class EnvironmentalIssueUpdateTable
    extends _is.UpdateTable<EnvironmentalIssueTable> {
  EnvironmentalIssueUpdateTable(super.table);

  _is.ColumnValue<String, String> complaintId(String value) => _is.ColumnValue(
    table.complaintId,
    value,
  );

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> clientRequestId(String value) =>
      _is.ColumnValue(
        table.clientRequestId,
        value,
      );

  _is.ColumnValue<String, String> issueName(String value) => _is.ColumnValue(
    table.issueName,
    value,
  );

  _is.ColumnValue<_ikrlj2pm.IssueCategory, _ikrlj2pm.IssueCategory> category(
    _ikrlj2pm.IssueCategory value,
  ) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_i19wmwkf.IssuePriority, _i19wmwkf.IssuePriority> priority(
    _i19wmwkf.IssuePriority value,
  ) => _is.ColumnValue(
    table.priority,
    value,
  );

  _is.ColumnValue<_i19wmwkf.IssuePriority, _i19wmwkf.IssuePriority>
  suggestedPriority(_i19wmwkf.IssuePriority value) => _is.ColumnValue(
    table.suggestedPriority,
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

  _is.ColumnValue<double, double> locationAccuracy(double value) =>
      _is.ColumnValue(
        table.locationAccuracy,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> locationCapturedAt(DateTime value) =>
      _is.ColumnValue(
        table.locationCapturedAt,
        value,
      );

  _is.ColumnValue<double, double> originalLatitude(double value) =>
      _is.ColumnValue(
        table.originalLatitude,
        value,
      );

  _is.ColumnValue<double, double> originalLongitude(double value) =>
      _is.ColumnValue(
        table.originalLongitude,
        value,
      );

  _is.ColumnValue<String, String> village(String value) => _is.ColumnValue(
    table.village,
    value,
  );

  _is.ColumnValue<String, String> mandal(String value) => _is.ColumnValue(
    table.mandal,
    value,
  );

  _is.ColumnValue<String, String> district(String value) => _is.ColumnValue(
    table.district,
    value,
  );

  _is.ColumnValue<String, String> state(String value) => _is.ColumnValue(
    table.state,
    value,
  );

  _is.ColumnValue<String, String> pinCode(String value) => _is.ColumnValue(
    table.pinCode,
    value,
  );

  _is.ColumnValue<String, String> nearbyAddress(String value) =>
      _is.ColumnValue(
        table.nearbyAddress,
        value,
      );

  _is.ColumnValue<String, String> landmark(String? value) => _is.ColumnValue(
    table.landmark,
    value,
  );

  _is.ColumnValue<bool, bool> locationManuallyCorrected(bool value) =>
      _is.ColumnValue(
        table.locationManuallyCorrected,
        value,
      );

  _is.ColumnValue<String, String> photoUrl(String value) => _is.ColumnValue(
    table.photoUrl,
    value,
  );

  _is.ColumnValue<String, String> photoStoragePath(String value) =>
      _is.ColumnValue(
        table.photoStoragePath,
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

  _is.ColumnValue<DateTime, DateTime> slaDueAt(DateTime? value) =>
      _is.ColumnValue(
        table.slaDueAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime? value) =>
      _is.ColumnValue(
        table.verifiedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> closedAt(DateTime? value) =>
      _is.ColumnValue(
        table.closedAt,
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

class EnvironmentalIssueTable extends _is.Table<int?> {
  EnvironmentalIssueTable({super.tableRelation})
    : super(tableName: 'environmental_issue') {
    updateTable = EnvironmentalIssueUpdateTable(this);
    complaintId = _is.ColumnString(
      'complaintId',
      this,
    );
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    clientRequestId = _is.ColumnString(
      'clientRequestId',
      this,
    );
    issueName = _is.ColumnString(
      'issueName',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    priority = _is.ColumnEnum(
      'priority',
      this,
      _is.EnumSerialization.byName,
    );
    suggestedPriority = _is.ColumnEnum(
      'suggestedPriority',
      this,
      _is.EnumSerialization.byName,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    locationAccuracy = _is.ColumnDouble(
      'locationAccuracy',
      this,
    );
    locationCapturedAt = _is.ColumnDateTime(
      'locationCapturedAt',
      this,
    );
    originalLatitude = _is.ColumnDouble(
      'originalLatitude',
      this,
    );
    originalLongitude = _is.ColumnDouble(
      'originalLongitude',
      this,
    );
    village = _is.ColumnString(
      'village',
      this,
    );
    mandal = _is.ColumnString(
      'mandal',
      this,
    );
    district = _is.ColumnString(
      'district',
      this,
    );
    state = _is.ColumnString(
      'state',
      this,
    );
    pinCode = _is.ColumnString(
      'pinCode',
      this,
    );
    nearbyAddress = _is.ColumnString(
      'nearbyAddress',
      this,
    );
    landmark = _is.ColumnString(
      'landmark',
      this,
    );
    locationManuallyCorrected = _is.ColumnBool(
      'locationManuallyCorrected',
      this,
    );
    photoUrl = _is.ColumnString(
      'photoUrl',
      this,
    );
    photoStoragePath = _is.ColumnString(
      'photoStoragePath',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    slaDueAt = _is.ColumnDateTime(
      'slaDueAt',
      this,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
    );
    closedAt = _is.ColumnDateTime(
      'closedAt',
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

  late final EnvironmentalIssueUpdateTable updateTable;

  /// Human-readable unique complaint reference ID (e.g. ECO-2026-000001).
  late final _is.ColumnString complaintId;

  /// Authenticated resident ID from the neighbor table.
  late final _is.ColumnInt userId;

  /// Client-generated idempotency key to prevent duplicate submissions.
  late final _is.ColumnString clientRequestId;

  /// Concise title describing the environmental problem.
  late final _is.ColumnString issueName;

  /// Selected environmental issue category.
  late final _is.ColumnEnum<_ikrlj2pm.IssueCategory> category;

  /// Detailed description provided by the resident.
  late final _is.ColumnString description;

  /// Priority level assigned to the issue.
  late final _is.ColumnEnum<_i19wmwkf.IssuePriority> priority;

  /// Priority originally suggested for the issue category.
  late final _is.ColumnEnum<_i19wmwkf.IssuePriority> suggestedPriority;

  /// Active latitude associated with the issue report.
  late final _is.ColumnDouble latitude;

  /// Active longitude associated with the issue report.
  late final _is.ColumnDouble longitude;

  /// GPS horizontal accuracy in meters at capture time.
  late final _is.ColumnDouble locationAccuracy;

  /// Timestamp when GPS coordinates were captured on the device.
  late final _is.ColumnDateTime locationCapturedAt;

  /// Preserved original GPS latitude even if administrative address is corrected.
  late final _is.ColumnDouble originalLatitude;

  /// Preserved original GPS longitude even if administrative address is corrected.
  late final _is.ColumnDouble originalLongitude;

  /// Village or locality name.
  late final _is.ColumnString village;

  /// Mandal, taluk, or sub-district name.
  late final _is.ColumnString mandal;

  /// District name.
  late final _is.ColumnString district;

  /// State name.
  late final _is.ColumnString state;

  /// Postal PIN code.
  late final _is.ColumnString pinCode;

  /// Nearby street or formatted address.
  late final _is.ColumnString nearbyAddress;

  /// Optional nearby landmark provided by the resident.
  late final _is.ColumnString landmark;

  /// Whether the resident manually corrected the reverse-geocoded location.
  late final _is.ColumnBool locationManuallyCorrected;

  /// Public URL of the primary evidence photograph.
  late final _is.ColumnString photoUrl;

  /// Storage path of the primary photograph in Serverpod storage.
  late final _is.ColumnString photoStoragePath;

  /// Current lifecycle status of the complaint.
  late final _is.ColumnEnum<_ib37fu8q.EnvironmentalIssueStatus> status;

  /// Optional target resolution timestamp based on issue category SLA.
  late final _is.ColumnDateTime slaDueAt;

  /// Timestamp when resolution evidence was submitted.
  late final _is.ColumnDateTime resolvedAt;

  /// Timestamp when resolution was confirmed resolved/verified.
  late final _is.ColumnDateTime verifiedAt;

  /// Timestamp when the complaint was closed.
  late final _is.ColumnDateTime closedAt;

  /// Timestamp when the issue was created.
  late final _is.ColumnDateTime createdAt;

  /// Timestamp when the issue was last updated.
  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    complaintId,
    userId,
    clientRequestId,
    issueName,
    category,
    description,
    priority,
    suggestedPriority,
    latitude,
    longitude,
    locationAccuracy,
    locationCapturedAt,
    originalLatitude,
    originalLongitude,
    village,
    mandal,
    district,
    state,
    pinCode,
    nearbyAddress,
    landmark,
    locationManuallyCorrected,
    photoUrl,
    photoStoragePath,
    status,
    slaDueAt,
    resolvedAt,
    verifiedAt,
    closedAt,
    createdAt,
    updatedAt,
  ];
}

class EnvironmentalIssueInclude extends _is.IncludeObject {
  EnvironmentalIssueInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => EnvironmentalIssue.t;
}

class EnvironmentalIssueIncludeList extends _is.IncludeList {
  EnvironmentalIssueIncludeList._({
    _is.WhereExpressionBuilder<EnvironmentalIssueTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EnvironmentalIssue.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => EnvironmentalIssue.t;
}

class EnvironmentalIssueRepository {
  const EnvironmentalIssueRepository._();

  /// Returns a list of [EnvironmentalIssue]s matching the given query parameters.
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
  Future<List<EnvironmentalIssue>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EnvironmentalIssueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EnvironmentalIssueTable>? orderBy,
    _is.OrderByListBuilder<EnvironmentalIssueTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EnvironmentalIssue>(
      where: where?.call(EnvironmentalIssue.t),
      orderBy: orderBy?.call(EnvironmentalIssue.t),
      orderByList: orderByList?.call(EnvironmentalIssue.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [EnvironmentalIssue]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `EnvironmentalIssue.t`.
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
  _ida.Stream<List<EnvironmentalIssue>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EnvironmentalIssueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EnvironmentalIssueTable>? orderBy,
    _is.OrderByListBuilder<EnvironmentalIssueTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<EnvironmentalIssue>(
      where: where?.call(EnvironmentalIssue.t),
      orderBy: orderBy?.call(EnvironmentalIssue.t),
      orderByList: orderByList?.call(EnvironmentalIssue.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [EnvironmentalIssue] matching the given query parameters.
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
  Future<EnvironmentalIssue?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EnvironmentalIssueTable>? where,
    int? offset,
    _is.OrderByBuilder<EnvironmentalIssueTable>? orderBy,
    _is.OrderByListBuilder<EnvironmentalIssueTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EnvironmentalIssue>(
      where: where?.call(EnvironmentalIssue.t),
      orderBy: orderBy?.call(EnvironmentalIssue.t),
      orderByList: orderByList?.call(EnvironmentalIssue.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EnvironmentalIssue] by its [id] or null if no such row exists.
  Future<EnvironmentalIssue?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EnvironmentalIssue>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EnvironmentalIssue]s in the list and returns the inserted rows.
  ///
  /// The returned [EnvironmentalIssue]s will have their `id` fields set.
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
  Future<List<EnvironmentalIssue>> insert(
    _is.DatabaseSession session,
    List<EnvironmentalIssue> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EnvironmentalIssue>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EnvironmentalIssue] and returns the inserted row.
  ///
  /// The returned [EnvironmentalIssue] will have its `id` field set.
  Future<EnvironmentalIssue> insertRow(
    _is.DatabaseSession session,
    EnvironmentalIssue row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EnvironmentalIssue>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EnvironmentalIssue]s in the list and returns the resulting rows.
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
  /// The returned [EnvironmentalIssue]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EnvironmentalIssue>> upsert(
    _is.DatabaseSession session,
    List<EnvironmentalIssue> rows, {
    required _is.ColumnSelections<EnvironmentalIssueTable> conflictColumns,
    _is.ColumnSelections<EnvironmentalIssueTable>? updateColumns,
    _is.WhereExpressionBuilder<EnvironmentalIssueTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EnvironmentalIssue>(
      rows,
      conflictColumns: conflictColumns(EnvironmentalIssue.t),
      updateColumns: updateColumns?.call(EnvironmentalIssue.t),
      updateWhere: updateWhere?.call(EnvironmentalIssue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EnvironmentalIssue] and returns the resulting row.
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
  /// The returned [EnvironmentalIssue] will have its `id` field set.
  Future<EnvironmentalIssue?> upsertRow(
    _is.DatabaseSession session,
    EnvironmentalIssue row, {
    required _is.ColumnSelections<EnvironmentalIssueTable> conflictColumns,
    _is.ColumnSelections<EnvironmentalIssueTable>? updateColumns,
    _is.WhereExpressionBuilder<EnvironmentalIssueTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EnvironmentalIssue>(
      row,
      conflictColumns: conflictColumns(EnvironmentalIssue.t),
      updateColumns: updateColumns?.call(EnvironmentalIssue.t),
      updateWhere: updateWhere?.call(EnvironmentalIssue.t),
      transaction: transaction,
    );
  }

  /// Updates all [EnvironmentalIssue]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EnvironmentalIssue>> update(
    _is.DatabaseSession session,
    List<EnvironmentalIssue> rows, {
    _is.ColumnSelections<EnvironmentalIssueTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EnvironmentalIssue>(
      rows,
      columns: columns?.call(EnvironmentalIssue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EnvironmentalIssue]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EnvironmentalIssue> updateRow(
    _is.DatabaseSession session,
    EnvironmentalIssue row, {
    _is.ColumnSelections<EnvironmentalIssueTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EnvironmentalIssue>(
      row,
      columns: columns?.call(EnvironmentalIssue.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EnvironmentalIssue] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EnvironmentalIssue?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<EnvironmentalIssueUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EnvironmentalIssue>(
      id,
      columnValues: columnValues(EnvironmentalIssue.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EnvironmentalIssue]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EnvironmentalIssue>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EnvironmentalIssueUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<EnvironmentalIssueTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EnvironmentalIssueTable>? orderBy,
    _is.OrderByListBuilder<EnvironmentalIssueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EnvironmentalIssue>(
      columnValues: columnValues(EnvironmentalIssue.t.updateTable),
      where: where(EnvironmentalIssue.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EnvironmentalIssue.t),
      orderByList: orderByList?.call(EnvironmentalIssue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EnvironmentalIssue]s in the list and returns the deleted rows.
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
  Future<List<EnvironmentalIssue>> delete(
    _is.DatabaseSession session,
    List<EnvironmentalIssue> rows, {
    _is.OrderByBuilder<EnvironmentalIssueTable>? orderBy,
    _is.OrderByListBuilder<EnvironmentalIssueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EnvironmentalIssue>(
      rows,
      orderBy: orderBy?.call(EnvironmentalIssue.t),
      orderByList: orderByList?.call(EnvironmentalIssue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EnvironmentalIssue].
  Future<EnvironmentalIssue> deleteRow(
    _is.DatabaseSession session,
    EnvironmentalIssue row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EnvironmentalIssue>(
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
  Future<List<EnvironmentalIssue>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EnvironmentalIssueTable> where,
    _is.OrderByBuilder<EnvironmentalIssueTable>? orderBy,
    _is.OrderByListBuilder<EnvironmentalIssueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EnvironmentalIssue>(
      where: where(EnvironmentalIssue.t),
      orderBy: orderBy?.call(EnvironmentalIssue.t),
      orderByList: orderByList?.call(EnvironmentalIssue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EnvironmentalIssueTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EnvironmentalIssue>(
      where: where?.call(EnvironmentalIssue.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EnvironmentalIssue] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EnvironmentalIssueTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EnvironmentalIssue>(
      where: where(EnvironmentalIssue.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
