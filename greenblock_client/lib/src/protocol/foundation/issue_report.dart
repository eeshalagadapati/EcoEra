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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../foundation/issue_status.dart' as _i3t1s138;

/// Civic or environmental issue reported by a resident.
abstract class IssueReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [IssueReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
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
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}
