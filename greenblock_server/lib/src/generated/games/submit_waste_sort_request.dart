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
import 'package:greenblock_server/src/generated/protocol.dart' as _iz2irv8v;
import 'package:serverpod/serverpod.dart' as _is;
import '../games/waste_sort_answer.dart' as _iy6d0598;

/// Request payload sent when a player finishes a Sort It Right session.
/// Score and correct count are intentionally excluded; the server computes them.
abstract class SubmitWasteSortRequest
    implements _is.SerializableModel, _is.ProtocolSerialization {
  SubmitWasteSortRequest._({
    this.userProfileId,
    this.playerIdentifier,
    required this.answers,
    this.clientCompletedAt,
  });

  factory SubmitWasteSortRequest({
    int? userProfileId,
    String? playerIdentifier,
    required List<_iy6d0598.WasteSortAnswer> answers,
    DateTime? clientCompletedAt,
  }) = _SubmitWasteSortRequestImpl;

  factory SubmitWasteSortRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SubmitWasteSortRequest(
      userProfileId: jsonSerialization['userProfileId'] as int?,
      playerIdentifier: jsonSerialization['playerIdentifier'] as String?,
      answers: _iz2irv8v.Protocol()
          .deserialize<List<_iy6d0598.WasteSortAnswer>>(
            jsonSerialization['answers'],
          ),
      clientCompletedAt: jsonSerialization['clientCompletedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['clientCompletedAt'],
            ),
    );
  }

  int? userProfileId;

  String? playerIdentifier;

  List<_iy6d0598.WasteSortAnswer> answers;

  DateTime? clientCompletedAt;

  /// Returns a shallow copy of this [SubmitWasteSortRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SubmitWasteSortRequest copyWith({
    int? userProfileId,
    String? playerIdentifier,
    List<_iy6d0598.WasteSortAnswer>? answers,
    DateTime? clientCompletedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SubmitWasteSortRequest',
      if (userProfileId != null) 'userProfileId': userProfileId,
      if (playerIdentifier != null) 'playerIdentifier': playerIdentifier,
      'answers': answers.toJson(valueToJson: (v) => v.toJson()),
      if (clientCompletedAt != null)
        'clientCompletedAt': clientCompletedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SubmitWasteSortRequest',
      if (userProfileId != null) 'userProfileId': userProfileId,
      if (playerIdentifier != null) 'playerIdentifier': playerIdentifier,
      'answers': answers.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (clientCompletedAt != null)
        'clientCompletedAt': clientCompletedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubmitWasteSortRequestImpl extends SubmitWasteSortRequest {
  _SubmitWasteSortRequestImpl({
    int? userProfileId,
    String? playerIdentifier,
    required List<_iy6d0598.WasteSortAnswer> answers,
    DateTime? clientCompletedAt,
  }) : super._(
         userProfileId: userProfileId,
         playerIdentifier: playerIdentifier,
         answers: answers,
         clientCompletedAt: clientCompletedAt,
       );

  /// Returns a shallow copy of this [SubmitWasteSortRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SubmitWasteSortRequest copyWith({
    Object? userProfileId = _Undefined,
    Object? playerIdentifier = _Undefined,
    List<_iy6d0598.WasteSortAnswer>? answers,
    DateTime? clientCompletedAt = const _is.$UndefinedDateTime(),
  }) {
    return SubmitWasteSortRequest(
      userProfileId: userProfileId is int? ? userProfileId : this.userProfileId,
      playerIdentifier: playerIdentifier is String?
          ? playerIdentifier
          : this.playerIdentifier,
      answers: answers ?? this.answers.map((e0) => e0.copyWith()).toList(),
      clientCompletedAt: clientCompletedAt is _is.UndefinedSentinel
          ? this.clientCompletedAt
          : clientCompletedAt,
    );
  }
}
