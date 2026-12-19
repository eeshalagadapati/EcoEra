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
import '../game/neighborhood_snapshot.dart' as _izx5k30u;

/// Result returned after attempting to mark a mission complete.
abstract class CompleteMissionResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CompleteMissionResult._({
    required this.alreadyCompleted,
    required this.pointsAwarded,
    required this.updatedNeighbor,
    required this.snapshot,
  });

  factory CompleteMissionResult({
    required bool alreadyCompleted,
    required int pointsAwarded,
    required _i1hh7evn.Neighbor updatedNeighbor,
    required _izx5k30u.NeighborhoodSnapshot snapshot,
  }) = _CompleteMissionResultImpl;

  factory CompleteMissionResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CompleteMissionResult(
      alreadyCompleted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['alreadyCompleted'],
      ),
      pointsAwarded: jsonSerialization['pointsAwarded'] as int,
      updatedNeighbor: _i838m6rq.Protocol().deserialize<_i1hh7evn.Neighbor>(
        jsonSerialization['updatedNeighbor'],
      ),
      snapshot: _i838m6rq.Protocol()
          .deserialize<_izx5k30u.NeighborhoodSnapshot>(
            jsonSerialization['snapshot'],
          ),
    );
  }

  bool alreadyCompleted;

  int pointsAwarded;

  _i1hh7evn.Neighbor updatedNeighbor;

  _izx5k30u.NeighborhoodSnapshot snapshot;

  /// Returns a shallow copy of this [CompleteMissionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CompleteMissionResult copyWith({
    bool? alreadyCompleted,
    int? pointsAwarded,
    _i1hh7evn.Neighbor? updatedNeighbor,
    _izx5k30u.NeighborhoodSnapshot? snapshot,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CompleteMissionResult',
      'alreadyCompleted': alreadyCompleted,
      'pointsAwarded': pointsAwarded,
      'updatedNeighbor': updatedNeighbor.toJson(),
      'snapshot': snapshot.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CompleteMissionResult',
      'alreadyCompleted': alreadyCompleted,
      'pointsAwarded': pointsAwarded,
      'updatedNeighbor': updatedNeighbor.toJsonForProtocol(),
      'snapshot': snapshot.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CompleteMissionResultImpl extends CompleteMissionResult {
  _CompleteMissionResultImpl({
    required bool alreadyCompleted,
    required int pointsAwarded,
    required _i1hh7evn.Neighbor updatedNeighbor,
    required _izx5k30u.NeighborhoodSnapshot snapshot,
  }) : super._(
         alreadyCompleted: alreadyCompleted,
         pointsAwarded: pointsAwarded,
         updatedNeighbor: updatedNeighbor,
         snapshot: snapshot,
       );

  /// Returns a shallow copy of this [CompleteMissionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CompleteMissionResult copyWith({
    bool? alreadyCompleted,
    int? pointsAwarded,
    _i1hh7evn.Neighbor? updatedNeighbor,
    _izx5k30u.NeighborhoodSnapshot? snapshot,
  }) {
    return CompleteMissionResult(
      alreadyCompleted: alreadyCompleted ?? this.alreadyCompleted,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      updatedNeighbor: updatedNeighbor ?? this.updatedNeighbor.copyWith(),
      snapshot: snapshot ?? this.snapshot.copyWith(),
    );
  }
}
