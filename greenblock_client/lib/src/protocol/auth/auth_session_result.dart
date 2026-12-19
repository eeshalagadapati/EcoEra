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
import '../game/neighbor.dart' as _i1hh7evn;

/// Authentication session payload returned to the Flutter client.
abstract class AuthSessionResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuthSessionResult._({
    required this.token,
    required this.neighbor,
    required this.role,
    required this.expiresAt,
  });

  factory AuthSessionResult({
    required String token,
    required _i1hh7evn.Neighbor neighbor,
    required String role,
    required DateTime expiresAt,
  }) = _AuthSessionResultImpl;

  factory AuthSessionResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthSessionResult(
      token: jsonSerialization['token'] as String,
      neighbor: _i838m6rq.Protocol().deserialize<_i1hh7evn.Neighbor>(
        jsonSerialization['neighbor'],
      ),
      role: jsonSerialization['role'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  String token;

  _i1hh7evn.Neighbor neighbor;

  String role;

  DateTime expiresAt;

  /// Returns a shallow copy of this [AuthSessionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuthSessionResult copyWith({
    String? token,
    _i1hh7evn.Neighbor? neighbor,
    String? role,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuthSessionResult',
      'token': token,
      'neighbor': neighbor.toJson(),
      'role': role,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuthSessionResult',
      'token': token,
      'neighbor': neighbor.toJsonForProtocol(),
      'role': role,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AuthSessionResultImpl extends AuthSessionResult {
  _AuthSessionResultImpl({
    required String token,
    required _i1hh7evn.Neighbor neighbor,
    required String role,
    required DateTime expiresAt,
  }) : super._(
         token: token,
         neighbor: neighbor,
         role: role,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [AuthSessionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuthSessionResult copyWith({
    String? token,
    _i1hh7evn.Neighbor? neighbor,
    String? role,
    DateTime? expiresAt,
  }) {
    return AuthSessionResult(
      token: token ?? this.token,
      neighbor: neighbor ?? this.neighbor.copyWith(),
      role: role ?? this.role,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
