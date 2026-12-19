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
import '../issues/issue_category.dart' as _ikrlj2pm;
import '../issues/issue_priority.dart' as _i19wmwkf;

/// Payload submitted by an authenticated resident to create an issue.
abstract class CreateIssueRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CreateIssueRequest._({
    required this.clientRequestId,
    required this.issueName,
    required this.category,
    required this.description,
    required this.requestedPriority,
    required this.latitude,
    required this.longitude,
    required this.originalLatitude,
    required this.originalLongitude,
    required this.locationAccuracy,
    required this.locationCapturedAt,
    required this.village,
    required this.mandal,
    required this.district,
    required this.state,
    required this.pinCode,
    required this.nearbyAddress,
    this.landmark,
    required this.locationManuallyCorrected,
    required this.photoStoragePath,
    required this.photoByteSize,
    required this.photoMimeType,
  });

  factory CreateIssueRequest({
    required String clientRequestId,
    required String issueName,
    required _ikrlj2pm.IssueCategory category,
    required String description,
    required _i19wmwkf.IssuePriority requestedPriority,
    required double latitude,
    required double longitude,
    required double originalLatitude,
    required double originalLongitude,
    required double locationAccuracy,
    required DateTime locationCapturedAt,
    required String village,
    required String mandal,
    required String district,
    required String state,
    required String pinCode,
    required String nearbyAddress,
    String? landmark,
    required bool locationManuallyCorrected,
    required String photoStoragePath,
    required int photoByteSize,
    required String photoMimeType,
  }) = _CreateIssueRequestImpl;

  factory CreateIssueRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return CreateIssueRequest(
      clientRequestId: jsonSerialization['clientRequestId'] as String,
      issueName: jsonSerialization['issueName'] as String,
      category: _ikrlj2pm.IssueCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      description: jsonSerialization['description'] as String,
      requestedPriority: _i19wmwkf.IssuePriority.fromJson(
        (jsonSerialization['requestedPriority'] as String),
      ),
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      originalLatitude: (jsonSerialization['originalLatitude'] as num)
          .toDouble(),
      originalLongitude: (jsonSerialization['originalLongitude'] as num)
          .toDouble(),
      locationAccuracy: (jsonSerialization['locationAccuracy'] as num)
          .toDouble(),
      locationCapturedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['locationCapturedAt'],
      ),
      village: jsonSerialization['village'] as String,
      mandal: jsonSerialization['mandal'] as String,
      district: jsonSerialization['district'] as String,
      state: jsonSerialization['state'] as String,
      pinCode: jsonSerialization['pinCode'] as String,
      nearbyAddress: jsonSerialization['nearbyAddress'] as String,
      landmark: jsonSerialization['landmark'] as String?,
      locationManuallyCorrected: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['locationManuallyCorrected'],
      ),
      photoStoragePath: jsonSerialization['photoStoragePath'] as String,
      photoByteSize: jsonSerialization['photoByteSize'] as int,
      photoMimeType: jsonSerialization['photoMimeType'] as String,
    );
  }

  String clientRequestId;

  String issueName;

  _ikrlj2pm.IssueCategory category;

  String description;

  _i19wmwkf.IssuePriority requestedPriority;

  double latitude;

  double longitude;

  double originalLatitude;

  double originalLongitude;

  double locationAccuracy;

  DateTime locationCapturedAt;

  String village;

  String mandal;

  String district;

  String state;

  String pinCode;

  String nearbyAddress;

  String? landmark;

  bool locationManuallyCorrected;

  String photoStoragePath;

  int photoByteSize;

  String photoMimeType;

  /// Returns a shallow copy of this [CreateIssueRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CreateIssueRequest copyWith({
    String? clientRequestId,
    String? issueName,
    _ikrlj2pm.IssueCategory? category,
    String? description,
    _i19wmwkf.IssuePriority? requestedPriority,
    double? latitude,
    double? longitude,
    double? originalLatitude,
    double? originalLongitude,
    double? locationAccuracy,
    DateTime? locationCapturedAt,
    String? village,
    String? mandal,
    String? district,
    String? state,
    String? pinCode,
    String? nearbyAddress,
    String? landmark,
    bool? locationManuallyCorrected,
    String? photoStoragePath,
    int? photoByteSize,
    String? photoMimeType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CreateIssueRequest',
      'clientRequestId': clientRequestId,
      'issueName': issueName,
      'category': category.toJson(),
      'description': description,
      'requestedPriority': requestedPriority.toJson(),
      'latitude': latitude,
      'longitude': longitude,
      'originalLatitude': originalLatitude,
      'originalLongitude': originalLongitude,
      'locationAccuracy': locationAccuracy,
      'locationCapturedAt': locationCapturedAt.toJson(),
      'village': village,
      'mandal': mandal,
      'district': district,
      'state': state,
      'pinCode': pinCode,
      'nearbyAddress': nearbyAddress,
      if (landmark != null) 'landmark': landmark,
      'locationManuallyCorrected': locationManuallyCorrected,
      'photoStoragePath': photoStoragePath,
      'photoByteSize': photoByteSize,
      'photoMimeType': photoMimeType,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CreateIssueRequest',
      'clientRequestId': clientRequestId,
      'issueName': issueName,
      'category': category.toJson(),
      'description': description,
      'requestedPriority': requestedPriority.toJson(),
      'latitude': latitude,
      'longitude': longitude,
      'originalLatitude': originalLatitude,
      'originalLongitude': originalLongitude,
      'locationAccuracy': locationAccuracy,
      'locationCapturedAt': locationCapturedAt.toJson(),
      'village': village,
      'mandal': mandal,
      'district': district,
      'state': state,
      'pinCode': pinCode,
      'nearbyAddress': nearbyAddress,
      if (landmark != null) 'landmark': landmark,
      'locationManuallyCorrected': locationManuallyCorrected,
      'photoStoragePath': photoStoragePath,
      'photoByteSize': photoByteSize,
      'photoMimeType': photoMimeType,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CreateIssueRequestImpl extends CreateIssueRequest {
  _CreateIssueRequestImpl({
    required String clientRequestId,
    required String issueName,
    required _ikrlj2pm.IssueCategory category,
    required String description,
    required _i19wmwkf.IssuePriority requestedPriority,
    required double latitude,
    required double longitude,
    required double originalLatitude,
    required double originalLongitude,
    required double locationAccuracy,
    required DateTime locationCapturedAt,
    required String village,
    required String mandal,
    required String district,
    required String state,
    required String pinCode,
    required String nearbyAddress,
    String? landmark,
    required bool locationManuallyCorrected,
    required String photoStoragePath,
    required int photoByteSize,
    required String photoMimeType,
  }) : super._(
         clientRequestId: clientRequestId,
         issueName: issueName,
         category: category,
         description: description,
         requestedPriority: requestedPriority,
         latitude: latitude,
         longitude: longitude,
         originalLatitude: originalLatitude,
         originalLongitude: originalLongitude,
         locationAccuracy: locationAccuracy,
         locationCapturedAt: locationCapturedAt,
         village: village,
         mandal: mandal,
         district: district,
         state: state,
         pinCode: pinCode,
         nearbyAddress: nearbyAddress,
         landmark: landmark,
         locationManuallyCorrected: locationManuallyCorrected,
         photoStoragePath: photoStoragePath,
         photoByteSize: photoByteSize,
         photoMimeType: photoMimeType,
       );

  /// Returns a shallow copy of this [CreateIssueRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CreateIssueRequest copyWith({
    String? clientRequestId,
    String? issueName,
    _ikrlj2pm.IssueCategory? category,
    String? description,
    _i19wmwkf.IssuePriority? requestedPriority,
    double? latitude,
    double? longitude,
    double? originalLatitude,
    double? originalLongitude,
    double? locationAccuracy,
    DateTime? locationCapturedAt,
    String? village,
    String? mandal,
    String? district,
    String? state,
    String? pinCode,
    String? nearbyAddress,
    Object? landmark = _Undefined,
    bool? locationManuallyCorrected,
    String? photoStoragePath,
    int? photoByteSize,
    String? photoMimeType,
  }) {
    return CreateIssueRequest(
      clientRequestId: clientRequestId ?? this.clientRequestId,
      issueName: issueName ?? this.issueName,
      category: category ?? this.category,
      description: description ?? this.description,
      requestedPriority: requestedPriority ?? this.requestedPriority,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      originalLatitude: originalLatitude ?? this.originalLatitude,
      originalLongitude: originalLongitude ?? this.originalLongitude,
      locationAccuracy: locationAccuracy ?? this.locationAccuracy,
      locationCapturedAt: locationCapturedAt ?? this.locationCapturedAt,
      village: village ?? this.village,
      mandal: mandal ?? this.mandal,
      district: district ?? this.district,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      nearbyAddress: nearbyAddress ?? this.nearbyAddress,
      landmark: landmark is String? ? landmark : this.landmark,
      locationManuallyCorrected:
          locationManuallyCorrected ?? this.locationManuallyCorrected,
      photoStoragePath: photoStoragePath ?? this.photoStoragePath,
      photoByteSize: photoByteSize ?? this.photoByteSize,
      photoMimeType: photoMimeType ?? this.photoMimeType,
    );
  }
}
