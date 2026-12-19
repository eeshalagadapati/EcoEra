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
import '../game/activity_entry.dart' as _i1ku4v9z;
import '../game/mission_status.dart' as _iditkv93;
import '../game/neighbor.dart' as _i1hh7evn;

/// Complete snapshot of the neighbourhood game state.
abstract class NeighborhoodSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NeighborhoodSnapshot._({
    required this.activeNeighbor,
    required this.missions,
    required this.leaderboard,
    required this.totalPoints,
    required this.goalPoints,
    required this.totalMissionsCompleted,
    required this.totalCo2SavedKg,
    required this.recentActivity,
  });

  factory NeighborhoodSnapshot({
    required _i1hh7evn.Neighbor activeNeighbor,
    required List<_iditkv93.MissionStatus> missions,
    required List<_i1hh7evn.Neighbor> leaderboard,
    required int totalPoints,
    required int goalPoints,
    required int totalMissionsCompleted,
    required double totalCo2SavedKg,
    required List<_i1ku4v9z.ActivityEntry> recentActivity,
  }) = _NeighborhoodSnapshotImpl;

  factory NeighborhoodSnapshot.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NeighborhoodSnapshot(
      activeNeighbor: _i838m6rq.Protocol().deserialize<_i1hh7evn.Neighbor>(
        jsonSerialization['activeNeighbor'],
      ),
      missions: _i838m6rq.Protocol().deserialize<List<_iditkv93.MissionStatus>>(
        jsonSerialization['missions'],
      ),
      leaderboard: _i838m6rq.Protocol().deserialize<List<_i1hh7evn.Neighbor>>(
        jsonSerialization['leaderboard'],
      ),
      totalPoints: jsonSerialization['totalPoints'] as int,
      goalPoints: jsonSerialization['goalPoints'] as int,
      totalMissionsCompleted:
          jsonSerialization['totalMissionsCompleted'] as int,
      totalCo2SavedKg: (jsonSerialization['totalCo2SavedKg'] as num).toDouble(),
      recentActivity: _i838m6rq.Protocol()
          .deserialize<List<_i1ku4v9z.ActivityEntry>>(
            jsonSerialization['recentActivity'],
          ),
    );
  }

  _i1hh7evn.Neighbor activeNeighbor;

  List<_iditkv93.MissionStatus> missions;

  List<_i1hh7evn.Neighbor> leaderboard;

  int totalPoints;

  int goalPoints;

  int totalMissionsCompleted;

  double totalCo2SavedKg;

  List<_i1ku4v9z.ActivityEntry> recentActivity;

  /// Returns a shallow copy of this [NeighborhoodSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NeighborhoodSnapshot copyWith({
    _i1hh7evn.Neighbor? activeNeighbor,
    List<_iditkv93.MissionStatus>? missions,
    List<_i1hh7evn.Neighbor>? leaderboard,
    int? totalPoints,
    int? goalPoints,
    int? totalMissionsCompleted,
    double? totalCo2SavedKg,
    List<_i1ku4v9z.ActivityEntry>? recentActivity,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NeighborhoodSnapshot',
      'activeNeighbor': activeNeighbor.toJson(),
      'missions': missions.toJson(valueToJson: (v) => v.toJson()),
      'leaderboard': leaderboard.toJson(valueToJson: (v) => v.toJson()),
      'totalPoints': totalPoints,
      'goalPoints': goalPoints,
      'totalMissionsCompleted': totalMissionsCompleted,
      'totalCo2SavedKg': totalCo2SavedKg,
      'recentActivity': recentActivity.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NeighborhoodSnapshot',
      'activeNeighbor': activeNeighbor.toJsonForProtocol(),
      'missions': missions.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'leaderboard': leaderboard.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'totalPoints': totalPoints,
      'goalPoints': goalPoints,
      'totalMissionsCompleted': totalMissionsCompleted,
      'totalCo2SavedKg': totalCo2SavedKg,
      'recentActivity': recentActivity.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _NeighborhoodSnapshotImpl extends NeighborhoodSnapshot {
  _NeighborhoodSnapshotImpl({
    required _i1hh7evn.Neighbor activeNeighbor,
    required List<_iditkv93.MissionStatus> missions,
    required List<_i1hh7evn.Neighbor> leaderboard,
    required int totalPoints,
    required int goalPoints,
    required int totalMissionsCompleted,
    required double totalCo2SavedKg,
    required List<_i1ku4v9z.ActivityEntry> recentActivity,
  }) : super._(
         activeNeighbor: activeNeighbor,
         missions: missions,
         leaderboard: leaderboard,
         totalPoints: totalPoints,
         goalPoints: goalPoints,
         totalMissionsCompleted: totalMissionsCompleted,
         totalCo2SavedKg: totalCo2SavedKg,
         recentActivity: recentActivity,
       );

  /// Returns a shallow copy of this [NeighborhoodSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NeighborhoodSnapshot copyWith({
    _i1hh7evn.Neighbor? activeNeighbor,
    List<_iditkv93.MissionStatus>? missions,
    List<_i1hh7evn.Neighbor>? leaderboard,
    int? totalPoints,
    int? goalPoints,
    int? totalMissionsCompleted,
    double? totalCo2SavedKg,
    List<_i1ku4v9z.ActivityEntry>? recentActivity,
  }) {
    return NeighborhoodSnapshot(
      activeNeighbor: activeNeighbor ?? this.activeNeighbor.copyWith(),
      missions: missions ?? this.missions.map((e0) => e0.copyWith()).toList(),
      leaderboard:
          leaderboard ?? this.leaderboard.map((e0) => e0.copyWith()).toList(),
      totalPoints: totalPoints ?? this.totalPoints,
      goalPoints: goalPoints ?? this.goalPoints,
      totalMissionsCompleted:
          totalMissionsCompleted ?? this.totalMissionsCompleted,
      totalCo2SavedKg: totalCo2SavedKg ?? this.totalCo2SavedKg,
      recentActivity:
          recentActivity ??
          this.recentActivity.map((e0) => e0.copyWith()).toList(),
    );
  }
}
