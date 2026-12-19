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

/// A curated waste item displayed in the Sort It Right mini-game.
abstract class WasteSortItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WasteSortItem._({
    required this.itemKey,
    required this.name,
    required this.iconKey,
    required this.correctBin,
    required this.explanation,
  });

  factory WasteSortItem({
    required String itemKey,
    required String name,
    required String iconKey,
    required _iij26cri.WasteBinType correctBin,
    required String explanation,
  }) = _WasteSortItemImpl;

  factory WasteSortItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return WasteSortItem(
      itemKey: jsonSerialization['itemKey'] as String,
      name: jsonSerialization['name'] as String,
      iconKey: jsonSerialization['iconKey'] as String,
      correctBin: _iij26cri.WasteBinType.fromJson(
        (jsonSerialization['correctBin'] as String),
      ),
      explanation: jsonSerialization['explanation'] as String,
    );
  }

  String itemKey;

  String name;

  String iconKey;

  _iij26cri.WasteBinType correctBin;

  String explanation;

  /// Returns a shallow copy of this [WasteSortItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WasteSortItem copyWith({
    String? itemKey,
    String? name,
    String? iconKey,
    _iij26cri.WasteBinType? correctBin,
    String? explanation,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WasteSortItem',
      'itemKey': itemKey,
      'name': name,
      'iconKey': iconKey,
      'correctBin': correctBin.toJson(),
      'explanation': explanation,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WasteSortItem',
      'itemKey': itemKey,
      'name': name,
      'iconKey': iconKey,
      'correctBin': correctBin.toJson(),
      'explanation': explanation,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WasteSortItemImpl extends WasteSortItem {
  _WasteSortItemImpl({
    required String itemKey,
    required String name,
    required String iconKey,
    required _iij26cri.WasteBinType correctBin,
    required String explanation,
  }) : super._(
         itemKey: itemKey,
         name: name,
         iconKey: iconKey,
         correctBin: correctBin,
         explanation: explanation,
       );

  /// Returns a shallow copy of this [WasteSortItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WasteSortItem copyWith({
    String? itemKey,
    String? name,
    String? iconKey,
    _iij26cri.WasteBinType? correctBin,
    String? explanation,
  }) {
    return WasteSortItem(
      itemKey: itemKey ?? this.itemKey,
      name: name ?? this.name,
      iconKey: iconKey ?? this.iconKey,
      correctBin: correctBin ?? this.correctBin,
      explanation: explanation ?? this.explanation,
    );
  }
}
