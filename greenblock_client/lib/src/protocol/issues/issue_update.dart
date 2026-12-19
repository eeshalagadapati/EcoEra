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
import '../issues/issue_status.dart' as _ib37fu8q;

/// Chronological status update and audit trail entry for a complaint.
abstract class IssueUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [IssueUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
