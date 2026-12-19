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

/// Record of a resident completing a sustainability mission.
abstract class MissionCompletion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MissionCompletion._({
    this.id,
    required this.missionId,
    required this.neighborId,
    required this.pointsAwarded,
    required this.co2SavedKg,
    this.note,
    required this.completedAt,
  });

  factory MissionCompletion({
    int? id,
    required int missionId,
    required int neighborId,
    required int pointsAwarded,
    required double co2SavedKg,
    String? note,
    required DateTime completedAt,
  }) = _MissionCompletionImpl;

  factory MissionCompletion.fromJson(Map<String, dynamic> jsonSerialization) {
    return MissionCompletion(
      id: jsonSerialization['id'] as int?,
      missionId: jsonSerialization['missionId'] as int,
      neighborId: jsonSerialization['neighborId'] as int,
      pointsAwarded: jsonSerialization['pointsAwarded'] as int,
      co2SavedKg: (jsonSerialization['co2SavedKg'] as num).toDouble(),
      note: jsonSerialization['note'] as String?,
      completedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['completedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// ID of the completed mission.
  int missionId;

  /// ID of the resident who completed the mission.
  int neighborId;

  /// Authoritative points awarded when the mission was completed.
  int pointsAwarded;

  /// Estimated CO2e saved recorded at completion time.
  double co2SavedKg;

  /// Optional short note added by the resident.
  String? note;

  /// Timestamp when completion was saved.
  DateTime completedAt;

  /// Returns a shallow copy of this [MissionCompletion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MissionCompletion copyWith({
    int? id,
    int? missionId,
    int? neighborId,
    int? pointsAwarded,
    double? co2SavedKg,
    String? note,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MissionCompletion',
      if (id != null) 'id': id,
      'missionId': missionId,
      'neighborId': neighborId,
      'pointsAwarded': pointsAwarded,
      'co2SavedKg': co2SavedKg,
      if (note != null) 'note': note,
      'completedAt': completedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MissionCompletion',
      if (id != null) 'id': id,
      'missionId': missionId,
      'neighborId': neighborId,
      'pointsAwarded': pointsAwarded,
      'co2SavedKg': co2SavedKg,
      if (note != null) 'note': note,
      'completedAt': completedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MissionCompletionImpl extends MissionCompletion {
  _MissionCompletionImpl({
    int? id,
    required int missionId,
    required int neighborId,
    required int pointsAwarded,
    required double co2SavedKg,
    String? note,
    required DateTime completedAt,
  }) : super._(
         id: id,
         missionId: missionId,
         neighborId: neighborId,
         pointsAwarded: pointsAwarded,
         co2SavedKg: co2SavedKg,
         note: note,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [MissionCompletion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MissionCompletion copyWith({
    Object? id = _Undefined,
    int? missionId,
    int? neighborId,
    int? pointsAwarded,
    double? co2SavedKg,
    Object? note = _Undefined,
    DateTime? completedAt,
  }) {
    return MissionCompletion(
      id: id is int? ? id : this.id,
      missionId: missionId ?? this.missionId,
      neighborId: neighborId ?? this.neighborId,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
      note: note is String? ? note : this.note,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
