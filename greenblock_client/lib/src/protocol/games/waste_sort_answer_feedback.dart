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
import '../games/waste_bin_type.dart' as _iij26cri;

/// Per-item validation feedback computed by the server.
abstract class WasteSortAnswerFeedback
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WasteSortAnswerFeedback._({
    required this.itemKey,
    required this.selectedBin,
    required this.correctBin,
    required this.isCorrect,
    required this.explanation,
  });

  factory WasteSortAnswerFeedback({
    required String itemKey,
    required _iij26cri.WasteBinType selectedBin,
    required _iij26cri.WasteBinType correctBin,
    required bool isCorrect,
    required String explanation,
  }) = _WasteSortAnswerFeedbackImpl;

  factory WasteSortAnswerFeedback.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return WasteSortAnswerFeedback(
      itemKey: jsonSerialization['itemKey'] as String,
      selectedBin: _iij26cri.WasteBinType.fromJson(
        (jsonSerialization['selectedBin'] as String),
      ),
      correctBin: _iij26cri.WasteBinType.fromJson(
        (jsonSerialization['correctBin'] as String),
      ),
      isCorrect: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCorrect'],
      ),
      explanation: jsonSerialization['explanation'] as String,
    );
  }

  String itemKey;

  _iij26cri.WasteBinType selectedBin;

  _iij26cri.WasteBinType correctBin;

  bool isCorrect;

  String explanation;

  /// Returns a shallow copy of this [WasteSortAnswerFeedback]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WasteSortAnswerFeedback copyWith({
    String? itemKey,
    _iij26cri.WasteBinType? selectedBin,
    _iij26cri.WasteBinType? correctBin,
    bool? isCorrect,
    String? explanation,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WasteSortAnswerFeedback',
      'itemKey': itemKey,
      'selectedBin': selectedBin.toJson(),
      'correctBin': correctBin.toJson(),
      'isCorrect': isCorrect,
      'explanation': explanation,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WasteSortAnswerFeedback',
      'itemKey': itemKey,
      'selectedBin': selectedBin.toJson(),
      'correctBin': correctBin.toJson(),
      'isCorrect': isCorrect,
      'explanation': explanation,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WasteSortAnswerFeedbackImpl extends WasteSortAnswerFeedback {
  _WasteSortAnswerFeedbackImpl({
    required String itemKey,
    required _iij26cri.WasteBinType selectedBin,
    required _iij26cri.WasteBinType correctBin,
    required bool isCorrect,
    required String explanation,
  }) : super._(
         itemKey: itemKey,
         selectedBin: selectedBin,
         correctBin: correctBin,
         isCorrect: isCorrect,
         explanation: explanation,
       );

  /// Returns a shallow copy of this [WasteSortAnswerFeedback]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WasteSortAnswerFeedback copyWith({
    String? itemKey,
    _iij26cri.WasteBinType? selectedBin,
    _iij26cri.WasteBinType? correctBin,
    bool? isCorrect,
    String? explanation,
  }) {
    return WasteSortAnswerFeedback(
      itemKey: itemKey ?? this.itemKey,
      selectedBin: selectedBin ?? this.selectedBin,
      correctBin: correctBin ?? this.correctBin,
      isCorrect: isCorrect ?? this.isCorrect,
      explanation: explanation ?? this.explanation,
    );
  }
}
