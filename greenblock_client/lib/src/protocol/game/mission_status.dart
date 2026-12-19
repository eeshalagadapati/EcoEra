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
import '../game/mission.dart' as _i7a83ey1;

/// Mission combined with completion state for the active resident.
abstract class MissionStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MissionStatus._({
    required this.mission,
    required this.isCompleted,
    this.completedAt,
    required this.completionCount,
  });

  factory MissionStatus({
    required _i7a83ey1.Mission mission,
    required bool isCompleted,
    DateTime? completedAt,
    required int completionCount,
  }) = _MissionStatusImpl;

  factory MissionStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return MissionStatus(
      mission: _i838m6rq.Protocol().deserialize<_i7a83ey1.Mission>(
        jsonSerialization['mission'],
      ),
      isCompleted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCompleted'],
      ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      completionCount: jsonSerialization['completionCount'] as int,
    );
  }

  _i7a83ey1.Mission mission;

  bool isCompleted;

  DateTime? completedAt;

  int completionCount;

  /// Returns a shallow copy of this [MissionStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MissionStatus copyWith({
    _i7a83ey1.Mission? mission,
    bool? isCompleted,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    int? completionCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MissionStatus',
      'mission': mission.toJson(),
      'isCompleted': isCompleted,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'completionCount': completionCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MissionStatus',
      'mission': mission.toJsonForProtocol(),
      'isCompleted': isCompleted,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'completionCount': completionCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MissionStatusImpl extends MissionStatus {
  _MissionStatusImpl({
    required _i7a83ey1.Mission mission,
    required bool isCompleted,
    DateTime? completedAt,
    required int completionCount,
  }) : super._(
         mission: mission,
         isCompleted: isCompleted,
         completedAt: completedAt,
         completionCount: completionCount,
       );

  /// Returns a shallow copy of this [MissionStatus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MissionStatus copyWith({
    _i7a83ey1.Mission? mission,
    bool? isCompleted,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    int? completionCount,
  }) {
    return MissionStatus(
      mission: mission ?? this.mission.copyWith(),
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      completionCount: completionCount ?? this.completionCount,
    );
  }
}
