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
import '../games/waste_sort_answer_feedback.dart' as _i1d218qz;
import '../games/waste_sort_session.dart' as _ifb8cd97;

/// Response returned after the server validates and saves a game session.
abstract class WasteSortSessionResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WasteSortSessionResult._({
    required this.session,
    required this.feedback,
  });

  factory WasteSortSessionResult({
    required _ifb8cd97.WasteSortSession session,
    required List<_i1d218qz.WasteSortAnswerFeedback> feedback,
  }) = _WasteSortSessionResultImpl;

  factory WasteSortSessionResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return WasteSortSessionResult(
      session: _i838m6rq.Protocol().deserialize<_ifb8cd97.WasteSortSession>(
        jsonSerialization['session'],
      ),
      feedback: _i838m6rq.Protocol()
          .deserialize<List<_i1d218qz.WasteSortAnswerFeedback>>(
            jsonSerialization['feedback'],
          ),
    );
  }

  _ifb8cd97.WasteSortSession session;

  List<_i1d218qz.WasteSortAnswerFeedback> feedback;

  /// Returns a shallow copy of this [WasteSortSessionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WasteSortSessionResult copyWith({
    _ifb8cd97.WasteSortSession? session,
    List<_i1d218qz.WasteSortAnswerFeedback>? feedback,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WasteSortSessionResult',
      'session': session.toJson(),
      'feedback': feedback.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WasteSortSessionResult',
      'session': session.toJsonForProtocol(),
      'feedback': feedback.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WasteSortSessionResultImpl extends WasteSortSessionResult {
  _WasteSortSessionResultImpl({
    required _ifb8cd97.WasteSortSession session,
    required List<_i1d218qz.WasteSortAnswerFeedback> feedback,
  }) : super._(
         session: session,
         feedback: feedback,
       );

  /// Returns a shallow copy of this [WasteSortSessionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WasteSortSessionResult copyWith({
    _ifb8cd97.WasteSortSession? session,
    List<_i1d218qz.WasteSortAnswerFeedback>? feedback,
  }) {
    return WasteSortSessionResult(
      session: session ?? this.session.copyWith(),
      feedback: feedback ?? this.feedback.map((e0) => e0.copyWith()).toList(),
    );
  }
}
