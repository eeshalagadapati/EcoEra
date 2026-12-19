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

/// Immutable points ledger transaction awarded by the backend.
/// Never store points only as a mutable total, and never accept writes from Flutter directly.
abstract class PointsLedgerEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PointsLedgerEntry._({
    this.id,
    required this.userId,
    required this.neighborhoodId,
    required this.actionRecordId,
    required this.reasonType,
    required this.pointsAwarded,
    required this.idempotencyKey,
    this.note,
    required this.createdAt,
  });

  factory PointsLedgerEntry({
    int? id,
    required int userId,
    required int neighborhoodId,
    required int actionRecordId,
    required String reasonType,
    required int pointsAwarded,
    required String idempotencyKey,
    String? note,
    required DateTime createdAt,
  }) = _PointsLedgerEntryImpl;

  factory PointsLedgerEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return PointsLedgerEntry(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      neighborhoodId: jsonSerialization['neighborhoodId'] as int,
      actionRecordId: jsonSerialization['actionRecordId'] as int,
      reasonType: jsonSerialization['reasonType'] as String,
      pointsAwarded: jsonSerialization['pointsAwarded'] as int,
      idempotencyKey: jsonSerialization['idempotencyKey'] as String,
      note: jsonSerialization['note'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Resident receiving or being adjusted for points.
  int userId;

  /// Neighbourhood credited for this ledger transaction.
  int neighborhoodId;

  /// Qualifying source action record.
  int actionRecordId;

  /// Transaction reason type (e.g. action_verified, streak_bonus, reversal).
  String reasonType;

  /// Signed integer points delta (positive for awards, negative only for reversals).
  int pointsAwarded;

  /// Unique idempotency key preventing duplicate awards (e.g. action_verified:<actionRecordId>).
  String idempotencyKey;

  /// Optional explanation note for auditing.
  String? note;

  /// Creation timestamp (UTC).
  DateTime createdAt;

  /// Returns a shallow copy of this [PointsLedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PointsLedgerEntry copyWith({
    int? id,
    int? userId,
    int? neighborhoodId,
    int? actionRecordId,
    String? reasonType,
    int? pointsAwarded,
    String? idempotencyKey,
    String? note,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PointsLedgerEntry',
      if (id != null) 'id': id,
      'userId': userId,
      'neighborhoodId': neighborhoodId,
      'actionRecordId': actionRecordId,
      'reasonType': reasonType,
      'pointsAwarded': pointsAwarded,
      'idempotencyKey': idempotencyKey,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PointsLedgerEntry',
      if (id != null) 'id': id,
      'userId': userId,
      'neighborhoodId': neighborhoodId,
      'actionRecordId': actionRecordId,
      'reasonType': reasonType,
      'pointsAwarded': pointsAwarded,
      'idempotencyKey': idempotencyKey,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PointsLedgerEntryImpl extends PointsLedgerEntry {
  _PointsLedgerEntryImpl({
    int? id,
    required int userId,
    required int neighborhoodId,
    required int actionRecordId,
    required String reasonType,
    required int pointsAwarded,
    required String idempotencyKey,
    String? note,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         neighborhoodId: neighborhoodId,
         actionRecordId: actionRecordId,
         reasonType: reasonType,
         pointsAwarded: pointsAwarded,
         idempotencyKey: idempotencyKey,
         note: note,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PointsLedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PointsLedgerEntry copyWith({
    Object? id = _Undefined,
    int? userId,
    int? neighborhoodId,
    int? actionRecordId,
    String? reasonType,
    int? pointsAwarded,
    String? idempotencyKey,
    Object? note = _Undefined,
    DateTime? createdAt,
  }) {
    return PointsLedgerEntry(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      neighborhoodId: neighborhoodId ?? this.neighborhoodId,
      actionRecordId: actionRecordId ?? this.actionRecordId,
      reasonType: reasonType ?? this.reasonType,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
