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
import '../issues/issue_category.dart' as _ikrlj2pm;
import '../issues/issue_priority.dart' as _i19wmwkf;
import '../issues/issue_status.dart' as _ib37fu8q;

/// Persisted environmental issue report submitted by a resident.
abstract class EnvironmentalIssue
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      locationCapturedAt: _isc.DateTimeJsonExtension.fromJson(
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
      locationManuallyCorrected: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['locationManuallyCorrected'],
      ),
      photoUrl: jsonSerialization['photoUrl'] as String,
      photoStoragePath: jsonSerialization['photoStoragePath'] as String,
      status: _ib37fu8q.EnvironmentalIssueStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      slaDueAt: jsonSerialization['slaDueAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['slaDueAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['verifiedAt'],
            ),
      closedAt: jsonSerialization['closedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['closedAt']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [EnvironmentalIssue]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? slaDueAt = const _isc.$UndefinedDateTime(),
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
    DateTime? closedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? slaDueAt = const _isc.$UndefinedDateTime(),
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
    DateTime? closedAt = const _isc.$UndefinedDateTime(),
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
      slaDueAt: slaDueAt is _isc.UndefinedSentinel ? this.slaDueAt : slaDueAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      verifiedAt: verifiedAt is _isc.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      closedAt: closedAt is _isc.UndefinedSentinel ? this.closedAt : closedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
