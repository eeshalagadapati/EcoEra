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
import '../foundation/membership_role.dart' as _iglarwb2;

/// Authoritative user-to-neighbourhood membership.
/// Unique constraint on userId enforces at most one active neighbourhood per user.
abstract class Membership
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Membership._({
    this.id,
    required this.userId,
    required this.neighborhoodId,
    required this.role,
    required this.isActive,
    required this.joinedAt,
    required this.updatedAt,
  });

  factory Membership({
    int? id,
    required int userId,
    required int neighborhoodId,
    required _iglarwb2.MembershipRole role,
    required bool isActive,
    required DateTime joinedAt,
    required DateTime updatedAt,
  }) = _MembershipImpl;

  factory Membership.fromJson(Map<String, dynamic> jsonSerialization) {
    return Membership(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      neighborhoodId: jsonSerialization['neighborhoodId'] as int,
      role: _iglarwb2.MembershipRole.fromJson(
        (jsonSerialization['role'] as String),
      ),
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      joinedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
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

  /// Owning user profile.
  int userId;

  /// Active neighbourhood the user belongs to.
  int neighborhoodId;

  /// Role inside the neighbourhood.
  _iglarwb2.MembershipRole role;

  /// Whether this membership is active.
  bool isActive;

  /// Timestamp when the user joined this neighbourhood (UTC).
  DateTime joinedAt;

  /// Last update timestamp (UTC).
  DateTime updatedAt;

  /// Returns a shallow copy of this [Membership]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Membership copyWith({
    int? id,
    int? userId,
    int? neighborhoodId,
    _iglarwb2.MembershipRole? role,
    bool? isActive,
    DateTime? joinedAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Membership',
      if (id != null) 'id': id,
      'userId': userId,
      'neighborhoodId': neighborhoodId,
      'role': role.toJson(),
      'isActive': isActive,
      'joinedAt': joinedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Membership',
      if (id != null) 'id': id,
      'userId': userId,
      'neighborhoodId': neighborhoodId,
      'role': role.toJson(),
      'isActive': isActive,
      'joinedAt': joinedAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MembershipImpl extends Membership {
  _MembershipImpl({
    int? id,
    required int userId,
    required int neighborhoodId,
    required _iglarwb2.MembershipRole role,
    required bool isActive,
    required DateTime joinedAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         neighborhoodId: neighborhoodId,
         role: role,
         isActive: isActive,
         joinedAt: joinedAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Membership]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Membership copyWith({
    Object? id = _Undefined,
    int? userId,
    int? neighborhoodId,
    _iglarwb2.MembershipRole? role,
    bool? isActive,
    DateTime? joinedAt,
    DateTime? updatedAt,
  }) {
    return Membership(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      neighborhoodId: neighborhoodId ?? this.neighborhoodId,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      joinedAt: joinedAt ?? this.joinedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
