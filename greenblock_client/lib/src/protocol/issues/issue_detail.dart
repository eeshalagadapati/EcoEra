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
import 'package:greenblock_client/src/protocol/protocol.dart' as _i838m6rq;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../issues/environmental_issue.dart' as _i7q6xzht;
import '../issues/issue_attachment.dart' as _i9z0qxf4;
import '../issues/issue_update.dart' as _ikv1xeme;

/// Full issue record paired with status updates and attachments.
abstract class IssueDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IssueDetail._({
    required this.issue,
    required this.updates,
    required this.attachments,
    required this.isOverdue,
  });

  factory IssueDetail({
    required _i7q6xzht.EnvironmentalIssue issue,
    required List<_ikv1xeme.IssueUpdate> updates,
    required List<_i9z0qxf4.IssueAttachment> attachments,
    required bool isOverdue,
  }) = _IssueDetailImpl;

  factory IssueDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return IssueDetail(
      issue: _i838m6rq.Protocol().deserialize<_i7q6xzht.EnvironmentalIssue>(
        jsonSerialization['issue'],
      ),
      updates: _i838m6rq.Protocol().deserialize<List<_ikv1xeme.IssueUpdate>>(
        jsonSerialization['updates'],
      ),
      attachments: _i838m6rq.Protocol()
          .deserialize<List<_i9z0qxf4.IssueAttachment>>(
            jsonSerialization['attachments'],
          ),
      isOverdue: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isOverdue'],
      ),
    );
  }

  _i7q6xzht.EnvironmentalIssue issue;

  List<_ikv1xeme.IssueUpdate> updates;

  List<_i9z0qxf4.IssueAttachment> attachments;

  bool isOverdue;

  /// Returns a shallow copy of this [IssueDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IssueDetail copyWith({
    _i7q6xzht.EnvironmentalIssue? issue,
    List<_ikv1xeme.IssueUpdate>? updates,
    List<_i9z0qxf4.IssueAttachment>? attachments,
    bool? isOverdue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IssueDetail',
      'issue': issue.toJson(),
      'updates': updates.toJson(valueToJson: (v) => v.toJson()),
      'attachments': attachments.toJson(valueToJson: (v) => v.toJson()),
      'isOverdue': isOverdue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IssueDetail',
      'issue': issue.toJsonForProtocol(),
      'updates': updates.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'attachments': attachments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'isOverdue': isOverdue,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _IssueDetailImpl extends IssueDetail {
  _IssueDetailImpl({
    required _i7q6xzht.EnvironmentalIssue issue,
    required List<_ikv1xeme.IssueUpdate> updates,
    required List<_i9z0qxf4.IssueAttachment> attachments,
    required bool isOverdue,
  }) : super._(
         issue: issue,
         updates: updates,
         attachments: attachments,
         isOverdue: isOverdue,
       );

  /// Returns a shallow copy of this [IssueDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IssueDetail copyWith({
    _i7q6xzht.EnvironmentalIssue? issue,
    List<_ikv1xeme.IssueUpdate>? updates,
    List<_i9z0qxf4.IssueAttachment>? attachments,
    bool? isOverdue,
  }) {
    return IssueDetail(
      issue: issue ?? this.issue.copyWith(),
      updates: updates ?? this.updates.map((e0) => e0.copyWith()).toList(),
      attachments:
          attachments ?? this.attachments.map((e0) => e0.copyWith()).toList(),
      isOverdue: isOverdue ?? this.isOverdue,
    );
  }
}
