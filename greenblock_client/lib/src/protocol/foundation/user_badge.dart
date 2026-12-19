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

/// Record of a badge awarded to a user.
/// Unique constraint on (userId, badgeDefinitionId) prevents duplicate awards.
abstract class UserBadge
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserBadge._({
    this.id,
    required this.userId,
    required this.badgeDefinitionId,
    this.sourceActionRecordId,
    required this.awardedAt,
  });

  factory UserBadge({
    int? id,
    required int userId,
    required int badgeDefinitionId,
    int? sourceActionRecordId,
    required DateTime awardedAt,
  }) = _UserBadgeImpl;

  factory UserBadge.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserBadge(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      badgeDefinitionId: jsonSerialization['badgeDefinitionId'] as int,
      sourceActionRecordId: jsonSerialization['sourceActionRecordId'] as int?,
      awardedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['awardedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// User who earned the badge.
  int userId;

  /// Badge definition that was earned.
  int badgeDefinitionId;

  /// Optional qualifying action record that triggered the award.
  int? sourceActionRecordId;

  /// Timestamp when the badge was awarded (UTC).
  DateTime awardedAt;

  /// Returns a shallow copy of this [UserBadge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserBadge copyWith({
    int? id,
    int? userId,
    int? badgeDefinitionId,
    int? sourceActionRecordId,
    DateTime? awardedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserBadge',
      if (id != null) 'id': id,
      'userId': userId,
      'badgeDefinitionId': badgeDefinitionId,
      if (sourceActionRecordId != null)
        'sourceActionRecordId': sourceActionRecordId,
      'awardedAt': awardedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserBadge',
      if (id != null) 'id': id,
      'userId': userId,
      'badgeDefinitionId': badgeDefinitionId,
      if (sourceActionRecordId != null)
        'sourceActionRecordId': sourceActionRecordId,
      'awardedAt': awardedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserBadgeImpl extends UserBadge {
  _UserBadgeImpl({
    int? id,
    required int userId,
    required int badgeDefinitionId,
    int? sourceActionRecordId,
    required DateTime awardedAt,
  }) : super._(
         id: id,
         userId: userId,
         badgeDefinitionId: badgeDefinitionId,
         sourceActionRecordId: sourceActionRecordId,
         awardedAt: awardedAt,
       );

  /// Returns a shallow copy of this [UserBadge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserBadge copyWith({
    Object? id = _Undefined,
    int? userId,
    int? badgeDefinitionId,
    Object? sourceActionRecordId = _Undefined,
    DateTime? awardedAt,
  }) {
    return UserBadge(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      badgeDefinitionId: badgeDefinitionId ?? this.badgeDefinitionId,
      sourceActionRecordId: sourceActionRecordId is int?
          ? sourceActionRecordId
          : this.sourceActionRecordId,
      awardedAt: awardedAt ?? this.awardedAt,
    );
  }
}
