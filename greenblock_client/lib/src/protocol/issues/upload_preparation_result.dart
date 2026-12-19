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

/// Upload authorization details for uploading an issue photograph.
abstract class UploadPreparationResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UploadPreparationResult._({
    required this.storagePath,
    required this.uploadDescription,
    required this.publicUrl,
  });

  factory UploadPreparationResult({
    required String storagePath,
    required String uploadDescription,
    required String publicUrl,
  }) = _UploadPreparationResultImpl;

  factory UploadPreparationResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return UploadPreparationResult(
      storagePath: jsonSerialization['storagePath'] as String,
      uploadDescription: jsonSerialization['uploadDescription'] as String,
      publicUrl: jsonSerialization['publicUrl'] as String,
    );
  }

  String storagePath;

  String uploadDescription;

  String publicUrl;

  /// Returns a shallow copy of this [UploadPreparationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UploadPreparationResult copyWith({
    String? storagePath,
    String? uploadDescription,
    String? publicUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UploadPreparationResult',
      'storagePath': storagePath,
      'uploadDescription': uploadDescription,
      'publicUrl': publicUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UploadPreparationResult',
      'storagePath': storagePath,
      'uploadDescription': uploadDescription,
      'publicUrl': publicUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UploadPreparationResultImpl extends UploadPreparationResult {
  _UploadPreparationResultImpl({
    required String storagePath,
    required String uploadDescription,
    required String publicUrl,
  }) : super._(
         storagePath: storagePath,
         uploadDescription: uploadDescription,
         publicUrl: publicUrl,
       );

  /// Returns a shallow copy of this [UploadPreparationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UploadPreparationResult copyWith({
    String? storagePath,
    String? uploadDescription,
    String? publicUrl,
  }) {
    return UploadPreparationResult(
      storagePath: storagePath ?? this.storagePath,
      uploadDescription: uploadDescription ?? this.uploadDescription,
      publicUrl: publicUrl ?? this.publicUrl,
    );
  }
}
