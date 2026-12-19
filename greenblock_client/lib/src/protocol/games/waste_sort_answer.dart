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

/// One player sorting choice submitted for server-side validation.
abstract class WasteSortAnswer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WasteSortAnswer._({
    required this.itemKey,
    required this.selectedBin,
  });

  factory WasteSortAnswer({
    required String itemKey,
    required _iij26cri.WasteBinType selectedBin,
  }) = _WasteSortAnswerImpl;

  factory WasteSortAnswer.fromJson(Map<String, dynamic> jsonSerialization) {
    return WasteSortAnswer(
      itemKey: jsonSerialization['itemKey'] as String,
      selectedBin: _iij26cri.WasteBinType.fromJson(
        (jsonSerialization['selectedBin'] as String),
      ),
    );
  }

  String itemKey;

  _iij26cri.WasteBinType selectedBin;

  /// Returns a shallow copy of this [WasteSortAnswer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WasteSortAnswer copyWith({
    String? itemKey,
    _iij26cri.WasteBinType? selectedBin,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WasteSortAnswer',
      'itemKey': itemKey,
      'selectedBin': selectedBin.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WasteSortAnswer',
      'itemKey': itemKey,
      'selectedBin': selectedBin.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WasteSortAnswerImpl extends WasteSortAnswer {
  _WasteSortAnswerImpl({
    required String itemKey,
    required _iij26cri.WasteBinType selectedBin,
  }) : super._(
         itemKey: itemKey,
         selectedBin: selectedBin,
       );

  /// Returns a shallow copy of this [WasteSortAnswer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WasteSortAnswer copyWith({
    String? itemKey,
    _iij26cri.WasteBinType? selectedBin,
  }) {
    return WasteSortAnswer(
      itemKey: itemKey ?? this.itemKey,
      selectedBin: selectedBin ?? this.selectedBin,
    );
  }
}
