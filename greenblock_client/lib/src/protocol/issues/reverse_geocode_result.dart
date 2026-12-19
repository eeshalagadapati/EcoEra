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

/// Structured administrative location resolved by the server from GPS coordinates.
abstract class ReverseGeocodeResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReverseGeocodeResult._({
    required this.village,
    required this.mandal,
    required this.district,
    required this.state,
    required this.pinCode,
    required this.nearbyAddress,
    this.rawDisplayName,
    this.rawAddressJson,
    required this.succeeded,
    this.errorMessage,
    required this.fromCache,
  });

  factory ReverseGeocodeResult({
    required String village,
    required String mandal,
    required String district,
    required String state,
    required String pinCode,
    required String nearbyAddress,
    String? rawDisplayName,
    String? rawAddressJson,
    required bool succeeded,
    String? errorMessage,
    required bool fromCache,
  }) = _ReverseGeocodeResultImpl;

  factory ReverseGeocodeResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ReverseGeocodeResult(
      village: jsonSerialization['village'] as String,
      mandal: jsonSerialization['mandal'] as String,
      district: jsonSerialization['district'] as String,
      state: jsonSerialization['state'] as String,
      pinCode: jsonSerialization['pinCode'] as String,
      nearbyAddress: jsonSerialization['nearbyAddress'] as String,
      rawDisplayName: jsonSerialization['rawDisplayName'] as String?,
      rawAddressJson: jsonSerialization['rawAddressJson'] as String?,
      succeeded: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['succeeded'],
      ),
      errorMessage: jsonSerialization['errorMessage'] as String?,
      fromCache: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['fromCache'],
      ),
    );
  }

  String village;

  String mandal;

  String district;

  String state;

  String pinCode;

  String nearbyAddress;

  String? rawDisplayName;

  String? rawAddressJson;

  bool succeeded;

  String? errorMessage;

  bool fromCache;

  /// Returns a shallow copy of this [ReverseGeocodeResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReverseGeocodeResult copyWith({
    String? village,
    String? mandal,
    String? district,
    String? state,
    String? pinCode,
    String? nearbyAddress,
    String? rawDisplayName,
    String? rawAddressJson,
    bool? succeeded,
    String? errorMessage,
    bool? fromCache,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReverseGeocodeResult',
      'village': village,
      'mandal': mandal,
      'district': district,
      'state': state,
      'pinCode': pinCode,
      'nearbyAddress': nearbyAddress,
      if (rawDisplayName != null) 'rawDisplayName': rawDisplayName,
      if (rawAddressJson != null) 'rawAddressJson': rawAddressJson,
      'succeeded': succeeded,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'fromCache': fromCache,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReverseGeocodeResult',
      'village': village,
      'mandal': mandal,
      'district': district,
      'state': state,
      'pinCode': pinCode,
      'nearbyAddress': nearbyAddress,
      if (rawDisplayName != null) 'rawDisplayName': rawDisplayName,
      if (rawAddressJson != null) 'rawAddressJson': rawAddressJson,
      'succeeded': succeeded,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'fromCache': fromCache,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReverseGeocodeResultImpl extends ReverseGeocodeResult {
  _ReverseGeocodeResultImpl({
    required String village,
    required String mandal,
    required String district,
    required String state,
    required String pinCode,
    required String nearbyAddress,
    String? rawDisplayName,
    String? rawAddressJson,
    required bool succeeded,
    String? errorMessage,
    required bool fromCache,
  }) : super._(
         village: village,
         mandal: mandal,
         district: district,
         state: state,
         pinCode: pinCode,
         nearbyAddress: nearbyAddress,
         rawDisplayName: rawDisplayName,
         rawAddressJson: rawAddressJson,
         succeeded: succeeded,
         errorMessage: errorMessage,
         fromCache: fromCache,
       );

  /// Returns a shallow copy of this [ReverseGeocodeResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReverseGeocodeResult copyWith({
    String? village,
    String? mandal,
    String? district,
    String? state,
    String? pinCode,
    String? nearbyAddress,
    Object? rawDisplayName = _Undefined,
    Object? rawAddressJson = _Undefined,
    bool? succeeded,
    Object? errorMessage = _Undefined,
    bool? fromCache,
  }) {
    return ReverseGeocodeResult(
      village: village ?? this.village,
      mandal: mandal ?? this.mandal,
      district: district ?? this.district,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      nearbyAddress: nearbyAddress ?? this.nearbyAddress,
      rawDisplayName: rawDisplayName is String?
          ? rawDisplayName
          : this.rawDisplayName,
      rawAddressJson: rawAddressJson is String?
          ? rawAddressJson
          : this.rawAddressJson,
      succeeded: succeeded ?? this.succeeded,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      fromCache: fromCache ?? this.fromCache,
    );
  }
}
