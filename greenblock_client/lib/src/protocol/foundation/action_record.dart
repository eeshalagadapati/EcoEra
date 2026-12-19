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
import '../foundation/action_verification_status.dart' as _ihawtf26;

/// Submitted sustainability action awaiting or completing verification.
abstract class ActionRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      submittedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['submittedAt'],
      ),
      verificationStatus: _ihawtf26.ActionVerificationStatus.fromJson(
        (jsonSerialization['verificationStatus'] as String),
      ),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['verifiedAt'],
            ),
      verifiedBy: jsonSerialization['verifiedBy'] as String?,
      rejectionReason: jsonSerialization['rejectionReason'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [ActionRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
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
      verifiedAt: verifiedAt is _isc.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      verifiedBy: verifiedBy is String? ? verifiedBy : this.verifiedBy,
      rejectionReason: rejectionReason is String?
          ? rejectionReason
          : this.rejectionReason,
    );
  }
}
