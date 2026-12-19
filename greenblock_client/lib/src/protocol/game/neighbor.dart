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

/// A participating resident in the neighbourhood sustainability game.
abstract class Neighbor
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Neighbor._({
    this.id,
    required this.handle,
    required this.displayName,
    required this.street,
    required this.totalPoints,
    required this.missionsCompleted,
    required this.avatarColorHex,
    required this.joinedAt,
  });

  factory Neighbor({
    int? id,
    required String handle,
    required String displayName,
    required String street,
    required int totalPoints,
    required int missionsCompleted,
    required String avatarColorHex,
    required DateTime joinedAt,
  }) = _NeighborImpl;

  factory Neighbor.fromJson(Map<String, dynamic> jsonSerialization) {
    return Neighbor(
      id: jsonSerialization['id'] as int?,
      handle: jsonSerialization['handle'] as String,
      displayName: jsonSerialization['displayName'] as String,
      street: jsonSerialization['street'] as String,
      totalPoints: jsonSerialization['totalPoints'] as int,
      missionsCompleted: jsonSerialization['missionsCompleted'] as int,
      avatarColorHex: jsonSerialization['avatarColorHex'] as String,
      joinedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Stable unique handle for lookup and seeding.
  String handle;

  /// Display name shown on the leaderboard.
  String displayName;

  /// Street or block label inside the neighbourhood.
  String street;

  /// Authoritative total points saved by the backend.
  int totalPoints;

  /// Total number of completed missions.
  int missionsCompleted;

  /// Hex color string used for the resident avatar badge.
  String avatarColorHex;

  /// When the resident joined the neighbourhood challenge.
  DateTime joinedAt;

  /// Returns a shallow copy of this [Neighbor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Neighbor copyWith({
    int? id,
    String? handle,
    String? displayName,
    String? street,
    int? totalPoints,
    int? missionsCompleted,
    String? avatarColorHex,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Neighbor',
      if (id != null) 'id': id,
      'handle': handle,
      'displayName': displayName,
      'street': street,
      'totalPoints': totalPoints,
      'missionsCompleted': missionsCompleted,
      'avatarColorHex': avatarColorHex,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Neighbor',
      if (id != null) 'id': id,
      'handle': handle,
      'displayName': displayName,
      'street': street,
      'totalPoints': totalPoints,
      'missionsCompleted': missionsCompleted,
      'avatarColorHex': avatarColorHex,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NeighborImpl extends Neighbor {
  _NeighborImpl({
    int? id,
    required String handle,
    required String displayName,
    required String street,
    required int totalPoints,
    required int missionsCompleted,
    required String avatarColorHex,
    required DateTime joinedAt,
  }) : super._(
         id: id,
         handle: handle,
         displayName: displayName,
         street: street,
         totalPoints: totalPoints,
         missionsCompleted: missionsCompleted,
         avatarColorHex: avatarColorHex,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [Neighbor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Neighbor copyWith({
    Object? id = _Undefined,
    String? handle,
    String? displayName,
    String? street,
    int? totalPoints,
    int? missionsCompleted,
    String? avatarColorHex,
    DateTime? joinedAt,
  }) {
    return Neighbor(
      id: id is int? ? id : this.id,
      handle: handle ?? this.handle,
      displayName: displayName ?? this.displayName,
      street: street ?? this.street,
      totalPoints: totalPoints ?? this.totalPoints,
      missionsCompleted: missionsCompleted ?? this.missionsCompleted,
      avatarColorHex: avatarColorHex ?? this.avatarColorHex,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
