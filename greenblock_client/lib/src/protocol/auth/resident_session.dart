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

/// Persisted authentication session for an EcoEra resident or operations user.
abstract class ResidentSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ResidentSession._({
    this.id,
    required this.tokenHash,
    required this.neighborId,
    required this.role,
    required this.createdAt,
    required this.expiresAt,
  });

  factory ResidentSession({
    int? id,
    required String tokenHash,
    required int neighborId,
    required String role,
    required DateTime createdAt,
    required DateTime expiresAt,
  }) = _ResidentSessionImpl;

  factory ResidentSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResidentSession(
      id: jsonSerialization['id'] as int?,
      tokenHash: jsonSerialization['tokenHash'] as String,
      neighborId: jsonSerialization['neighborId'] as int,
      role: jsonSerialization['role'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// SHA-256 hash of the bearer token presented by the client.
  String tokenHash;

  /// Resident ID from the neighbor table.
  int neighborId;

  /// Role assigned to this session ('resident', 'reviewer', or 'verifier').
  String role;

  /// Timestamp when the session was issued.
  DateTime createdAt;

  /// Timestamp when the session expires.
  DateTime expiresAt;

  /// Returns a shallow copy of this [ResidentSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ResidentSession copyWith({
    int? id,
    String? tokenHash,
    int? neighborId,
    String? role,
    DateTime? createdAt,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResidentSession',
      if (id != null) 'id': id,
      'tokenHash': tokenHash,
      'neighborId': neighborId,
      'role': role,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResidentSession',
      if (id != null) 'id': id,
      'tokenHash': tokenHash,
      'neighborId': neighborId,
      'role': role,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ResidentSessionImpl extends ResidentSession {
  _ResidentSessionImpl({
    int? id,
    required String tokenHash,
    required int neighborId,
    required String role,
    required DateTime createdAt,
    required DateTime expiresAt,
  }) : super._(
         id: id,
         tokenHash: tokenHash,
         neighborId: neighborId,
         role: role,
         createdAt: createdAt,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [ResidentSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ResidentSession copyWith({
    Object? id = _Undefined,
    String? tokenHash,
    int? neighborId,
    String? role,
    DateTime? createdAt,
    DateTime? expiresAt,
  }) {
    return ResidentSession(
      id: id is int? ? id : this.id,
      tokenHash: tokenHash ?? this.tokenHash,
      neighborId: neighborId ?? this.neighborId,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
