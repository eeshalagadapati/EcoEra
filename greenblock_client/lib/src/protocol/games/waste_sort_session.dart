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

/// Stored educational game participation session for Sort It Right.
/// Kept intentionally separate from verified actions, streaks, and Eco-City ledger points.
abstract class WasteSortSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WasteSortSession._({
    this.id,
    this.userProfileId,
    this.playerIdentifier,
    required this.gameKey,
    required this.participationType,
    required this.score,
    required this.correctCount,
    required this.totalQuestions,
    required this.completedAt,
  });

  factory WasteSortSession({
    int? id,
    int? userProfileId,
    String? playerIdentifier,
    required String gameKey,
    required String participationType,
    required int score,
    required int correctCount,
    required int totalQuestions,
    required DateTime completedAt,
  }) = _WasteSortSessionImpl;

  factory WasteSortSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return WasteSortSession(
      id: jsonSerialization['id'] as int?,
      userProfileId: jsonSerialization['userProfileId'] as int?,
      playerIdentifier: jsonSerialization['playerIdentifier'] as String?,
      gameKey: jsonSerialization['gameKey'] as String,
      participationType: jsonSerialization['participationType'] as String,
      score: jsonSerialization['score'] as int,
      correctCount: jsonSerialization['correctCount'] as int,
      totalQuestions: jsonSerialization['totalQuestions'] as int,
      completedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['completedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Optional link to an authenticated UserProfile once login is connected.
  int? userProfileId;

  /// Optional lightweight player identifier when no UserProfile is active.
  String? playerIdentifier;

  /// Stable game key ('sort_it_right').
  String gameKey;

  /// Always 'educational_game' to separate learning sessions from verified impact.
  String participationType;

  /// Authoritative score calculated by the server (10 points per correct sort).
  int score;

  /// Authoritative count of correctly sorted items.
  int correctCount;

  /// Total unique curated items validated in this session.
  int totalQuestions;

  /// Server timestamp when this session was saved (UTC).
  DateTime completedAt;

  /// Returns a shallow copy of this [WasteSortSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WasteSortSession copyWith({
    int? id,
    int? userProfileId,
    String? playerIdentifier,
    String? gameKey,
    String? participationType,
    int? score,
    int? correctCount,
    int? totalQuestions,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WasteSortSession',
      if (id != null) 'id': id,
      if (userProfileId != null) 'userProfileId': userProfileId,
      if (playerIdentifier != null) 'playerIdentifier': playerIdentifier,
      'gameKey': gameKey,
      'participationType': participationType,
      'score': score,
      'correctCount': correctCount,
      'totalQuestions': totalQuestions,
      'completedAt': completedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WasteSortSession',
      if (id != null) 'id': id,
      if (userProfileId != null) 'userProfileId': userProfileId,
      if (playerIdentifier != null) 'playerIdentifier': playerIdentifier,
      'gameKey': gameKey,
      'participationType': participationType,
      'score': score,
      'correctCount': correctCount,
      'totalQuestions': totalQuestions,
      'completedAt': completedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WasteSortSessionImpl extends WasteSortSession {
  _WasteSortSessionImpl({
    int? id,
    int? userProfileId,
    String? playerIdentifier,
    required String gameKey,
    required String participationType,
    required int score,
    required int correctCount,
    required int totalQuestions,
    required DateTime completedAt,
  }) : super._(
         id: id,
         userProfileId: userProfileId,
         playerIdentifier: playerIdentifier,
         gameKey: gameKey,
         participationType: participationType,
         score: score,
         correctCount: correctCount,
         totalQuestions: totalQuestions,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [WasteSortSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WasteSortSession copyWith({
    Object? id = _Undefined,
    Object? userProfileId = _Undefined,
    Object? playerIdentifier = _Undefined,
    String? gameKey,
    String? participationType,
    int? score,
    int? correctCount,
    int? totalQuestions,
    DateTime? completedAt,
  }) {
    return WasteSortSession(
      id: id is int? ? id : this.id,
      userProfileId: userProfileId is int? ? userProfileId : this.userProfileId,
      playerIdentifier: playerIdentifier is String?
          ? playerIdentifier
          : this.playerIdentifier,
      gameKey: gameKey ?? this.gameKey,
      participationType: participationType ?? this.participationType,
      score: score ?? this.score,
      correctCount: correctCount ?? this.correctCount,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
