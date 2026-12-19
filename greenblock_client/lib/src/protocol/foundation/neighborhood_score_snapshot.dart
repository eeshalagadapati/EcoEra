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

/// Cached civic score snapshot for a neighbourhood and reporting period.
/// Leaderboard rank is intentionally NOT stored here; calculate it at query time from scores or ledger totals.
abstract class NeighborhoodScoreSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NeighborhoodScoreSnapshot._({
    this.id,
    required this.neighborhoodId,
    required this.periodKey,
    required this.periodStartUtc,
    required this.periodEndUtc,
    required this.scoreValue,
    required this.totalLedgerPoints,
    required this.verifiedActionsCount,
    required this.resolvedIssuesCount,
    required this.activeResidentsCount,
    required this.componentBreakdownJson,
    required this.calculatedAt,
  });

  factory NeighborhoodScoreSnapshot({
    int? id,
    required int neighborhoodId,
    required String periodKey,
    required DateTime periodStartUtc,
    required DateTime periodEndUtc,
    required int scoreValue,
    required int totalLedgerPoints,
    required int verifiedActionsCount,
    required int resolvedIssuesCount,
    required int activeResidentsCount,
    required String componentBreakdownJson,
    required DateTime calculatedAt,
  }) = _NeighborhoodScoreSnapshotImpl;

  factory NeighborhoodScoreSnapshot.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NeighborhoodScoreSnapshot(
      id: jsonSerialization['id'] as int?,
      neighborhoodId: jsonSerialization['neighborhoodId'] as int,
      periodKey: jsonSerialization['periodKey'] as String,
      periodStartUtc: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['periodStartUtc'],
      ),
      periodEndUtc: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['periodEndUtc'],
      ),
      scoreValue: jsonSerialization['scoreValue'] as int,
      totalLedgerPoints: jsonSerialization['totalLedgerPoints'] as int,
      verifiedActionsCount: jsonSerialization['verifiedActionsCount'] as int,
      resolvedIssuesCount: jsonSerialization['resolvedIssuesCount'] as int,
      activeResidentsCount: jsonSerialization['activeResidentsCount'] as int,
      componentBreakdownJson:
          jsonSerialization['componentBreakdownJson'] as String,
      calculatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['calculatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Neighbourhood being scored.
  int neighborhoodId;

  /// Canonical UTC period identifier (e.g. 2026-W51, 2026-12, all-time).
  String periodKey;

  /// Inclusive period start timestamp (UTC).
  DateTime periodStartUtc;

  /// Exclusive period end timestamp (UTC).
  DateTime periodEndUtc;

  /// Calculated composite civic score value for this period.
  int scoreValue;

  /// Component total: sum of points_ledger_entry.pointsAwarded inside the period.
  int totalLedgerPoints;

  /// Component total: count of verified actions inside the period.
  int verifiedActionsCount;

  /// Component total: count of resolved issue reports inside the period.
  int resolvedIssuesCount;

  /// Component total: distinct active users contributing inside the period.
  int activeResidentsCount;

  /// JSON breakdown describing weights and sub-scores explaining scoreValue.
  String componentBreakdownJson;

  /// Timestamp when this snapshot was calculated (UTC).
  DateTime calculatedAt;

  /// Returns a shallow copy of this [NeighborhoodScoreSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NeighborhoodScoreSnapshot copyWith({
    int? id,
    int? neighborhoodId,
    String? periodKey,
    DateTime? periodStartUtc,
    DateTime? periodEndUtc,
    int? scoreValue,
    int? totalLedgerPoints,
    int? verifiedActionsCount,
    int? resolvedIssuesCount,
    int? activeResidentsCount,
    String? componentBreakdownJson,
    DateTime? calculatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NeighborhoodScoreSnapshot',
      if (id != null) 'id': id,
      'neighborhoodId': neighborhoodId,
      'periodKey': periodKey,
      'periodStartUtc': periodStartUtc.toJson(),
      'periodEndUtc': periodEndUtc.toJson(),
      'scoreValue': scoreValue,
      'totalLedgerPoints': totalLedgerPoints,
      'verifiedActionsCount': verifiedActionsCount,
      'resolvedIssuesCount': resolvedIssuesCount,
      'activeResidentsCount': activeResidentsCount,
      'componentBreakdownJson': componentBreakdownJson,
      'calculatedAt': calculatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NeighborhoodScoreSnapshot',
      if (id != null) 'id': id,
      'neighborhoodId': neighborhoodId,
      'periodKey': periodKey,
      'periodStartUtc': periodStartUtc.toJson(),
      'periodEndUtc': periodEndUtc.toJson(),
      'scoreValue': scoreValue,
      'totalLedgerPoints': totalLedgerPoints,
      'verifiedActionsCount': verifiedActionsCount,
      'resolvedIssuesCount': resolvedIssuesCount,
      'activeResidentsCount': activeResidentsCount,
      'componentBreakdownJson': componentBreakdownJson,
      'calculatedAt': calculatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NeighborhoodScoreSnapshotImpl extends NeighborhoodScoreSnapshot {
  _NeighborhoodScoreSnapshotImpl({
    int? id,
    required int neighborhoodId,
    required String periodKey,
    required DateTime periodStartUtc,
    required DateTime periodEndUtc,
    required int scoreValue,
    required int totalLedgerPoints,
    required int verifiedActionsCount,
    required int resolvedIssuesCount,
    required int activeResidentsCount,
    required String componentBreakdownJson,
    required DateTime calculatedAt,
  }) : super._(
         id: id,
         neighborhoodId: neighborhoodId,
         periodKey: periodKey,
         periodStartUtc: periodStartUtc,
         periodEndUtc: periodEndUtc,
         scoreValue: scoreValue,
         totalLedgerPoints: totalLedgerPoints,
         verifiedActionsCount: verifiedActionsCount,
         resolvedIssuesCount: resolvedIssuesCount,
         activeResidentsCount: activeResidentsCount,
         componentBreakdownJson: componentBreakdownJson,
         calculatedAt: calculatedAt,
       );

  /// Returns a shallow copy of this [NeighborhoodScoreSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NeighborhoodScoreSnapshot copyWith({
    Object? id = _Undefined,
    int? neighborhoodId,
    String? periodKey,
    DateTime? periodStartUtc,
    DateTime? periodEndUtc,
    int? scoreValue,
    int? totalLedgerPoints,
    int? verifiedActionsCount,
    int? resolvedIssuesCount,
    int? activeResidentsCount,
    String? componentBreakdownJson,
    DateTime? calculatedAt,
  }) {
    return NeighborhoodScoreSnapshot(
      id: id is int? ? id : this.id,
      neighborhoodId: neighborhoodId ?? this.neighborhoodId,
      periodKey: periodKey ?? this.periodKey,
      periodStartUtc: periodStartUtc ?? this.periodStartUtc,
      periodEndUtc: periodEndUtc ?? this.periodEndUtc,
      scoreValue: scoreValue ?? this.scoreValue,
      totalLedgerPoints: totalLedgerPoints ?? this.totalLedgerPoints,
      verifiedActionsCount: verifiedActionsCount ?? this.verifiedActionsCount,
      resolvedIssuesCount: resolvedIssuesCount ?? this.resolvedIssuesCount,
      activeResidentsCount: activeResidentsCount ?? this.activeResidentsCount,
      componentBreakdownJson:
          componentBreakdownJson ?? this.componentBreakdownJson,
      calculatedAt: calculatedAt ?? this.calculatedAt,
    );
  }
}
