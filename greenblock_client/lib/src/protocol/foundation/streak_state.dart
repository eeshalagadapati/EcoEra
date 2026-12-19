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

/// Current and longest streak counters per user and action type.
/// All qualifying dates are normalized to UTC midnight (YYYY-MM-DDT00:00:00Z).
abstract class StreakState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StreakState._({
    this.id,
    required this.userId,
    required this.actionType,
    required this.currentStreak,
    required this.longestStreak,
    this.lastQualifyingDateUtc,
    required this.updatedAt,
  });

  factory StreakState({
    int? id,
    required int userId,
    required String actionType,
    required int currentStreak,
    required int longestStreak,
    DateTime? lastQualifyingDateUtc,
    required DateTime updatedAt,
  }) = _StreakStateImpl;

  factory StreakState.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreakState(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      actionType: jsonSerialization['actionType'] as String,
      currentStreak: jsonSerialization['currentStreak'] as int,
      longestStreak: jsonSerialization['longestStreak'] as int,
      lastQualifyingDateUtc: jsonSerialization['lastQualifyingDateUtc'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastQualifyingDateUtc'],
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

  /// User owning this streak counter.
  int userId;

  /// Action type key (or 'any' for an overall sustainability streak).
  String actionType;

  /// Current consecutive qualifying days.
  int currentStreak;

  /// Historical longest consecutive qualifying days.
  int longestStreak;

  /// Most recent qualifying calendar date normalized to UTC midnight.
  DateTime? lastQualifyingDateUtc;

  /// Last update timestamp (UTC).
  DateTime updatedAt;

  /// Returns a shallow copy of this [StreakState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StreakState copyWith({
    int? id,
    int? userId,
    String? actionType,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastQualifyingDateUtc = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreakState',
      if (id != null) 'id': id,
      'userId': userId,
      'actionType': actionType,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      if (lastQualifyingDateUtc != null)
        'lastQualifyingDateUtc': lastQualifyingDateUtc?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreakState',
      if (id != null) 'id': id,
      'userId': userId,
      'actionType': actionType,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      if (lastQualifyingDateUtc != null)
        'lastQualifyingDateUtc': lastQualifyingDateUtc?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StreakStateImpl extends StreakState {
  _StreakStateImpl({
    int? id,
    required int userId,
    required String actionType,
    required int currentStreak,
    required int longestStreak,
    DateTime? lastQualifyingDateUtc,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         actionType: actionType,
         currentStreak: currentStreak,
         longestStreak: longestStreak,
         lastQualifyingDateUtc: lastQualifyingDateUtc,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [StreakState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StreakState copyWith({
    Object? id = _Undefined,
    int? userId,
    String? actionType,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastQualifyingDateUtc = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return StreakState(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      actionType: actionType ?? this.actionType,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastQualifyingDateUtc: lastQualifyingDateUtc is _isc.UndefinedSentinel
          ? this.lastQualifyingDateUtc
          : lastQualifyingDateUtc,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
