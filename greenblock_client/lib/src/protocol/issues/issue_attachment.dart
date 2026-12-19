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

/// Photographic or documentary attachment associated with an issue.
abstract class IssueAttachment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IssueAttachment._({
    this.id,
    required this.issueId,
    required this.uploadedByUserId,
    required this.attachmentType,
    required this.storagePath,
    required this.publicUrl,
    required this.mimeType,
    required this.byteSize,
    required this.capturedAt,
    required this.createdAt,
  });

  factory IssueAttachment({
    int? id,
    required int issueId,
    required int uploadedByUserId,
    required String attachmentType,
    required String storagePath,
    required String publicUrl,
    required String mimeType,
    required int byteSize,
    required DateTime capturedAt,
    required DateTime createdAt,
  }) = _IssueAttachmentImpl;

  factory IssueAttachment.fromJson(Map<String, dynamic> jsonSerialization) {
    return IssueAttachment(
      id: jsonSerialization['id'] as int?,
      issueId: jsonSerialization['issueId'] as int,
      uploadedByUserId: jsonSerialization['uploadedByUserId'] as int,
      attachmentType: jsonSerialization['attachmentType'] as String,
      storagePath: jsonSerialization['storagePath'] as String,
      publicUrl: jsonSerialization['publicUrl'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      byteSize: jsonSerialization['byteSize'] as int,
      capturedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['capturedAt'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Parent environmental issue ID.
  int issueId;

  /// Authenticated user who uploaded the attachment.
  int uploadedByUserId;

  /// Role of attachment: initial_evidence, resolution_evidence, or verification_evidence.
  String attachmentType;

  /// Storage path inside Serverpod cloud storage.
  String storagePath;

  /// Public download URL for rendering the image.
  String publicUrl;

  /// MIME type of the uploaded file.
  String mimeType;

  /// File size in bytes.
  int byteSize;

  /// Timestamp when the photo was captured.
  DateTime capturedAt;

  /// Timestamp when the attachment record was created.
  DateTime createdAt;

  /// Returns a shallow copy of this [IssueAttachment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IssueAttachment copyWith({
    int? id,
    int? issueId,
    int? uploadedByUserId,
    String? attachmentType,
    String? storagePath,
    String? publicUrl,
    String? mimeType,
    int? byteSize,
    DateTime? capturedAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IssueAttachment',
      if (id != null) 'id': id,
      'issueId': issueId,
      'uploadedByUserId': uploadedByUserId,
      'attachmentType': attachmentType,
      'storagePath': storagePath,
      'publicUrl': publicUrl,
      'mimeType': mimeType,
      'byteSize': byteSize,
      'capturedAt': capturedAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IssueAttachment',
      if (id != null) 'id': id,
      'issueId': issueId,
      'uploadedByUserId': uploadedByUserId,
      'attachmentType': attachmentType,
      'storagePath': storagePath,
      'publicUrl': publicUrl,
      'mimeType': mimeType,
      'byteSize': byteSize,
      'capturedAt': capturedAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IssueAttachmentImpl extends IssueAttachment {
  _IssueAttachmentImpl({
    int? id,
    required int issueId,
    required int uploadedByUserId,
    required String attachmentType,
    required String storagePath,
    required String publicUrl,
    required String mimeType,
    required int byteSize,
    required DateTime capturedAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         issueId: issueId,
         uploadedByUserId: uploadedByUserId,
         attachmentType: attachmentType,
         storagePath: storagePath,
         publicUrl: publicUrl,
         mimeType: mimeType,
         byteSize: byteSize,
         capturedAt: capturedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [IssueAttachment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IssueAttachment copyWith({
    Object? id = _Undefined,
    int? issueId,
    int? uploadedByUserId,
    String? attachmentType,
    String? storagePath,
    String? publicUrl,
    String? mimeType,
    int? byteSize,
    DateTime? capturedAt,
    DateTime? createdAt,
  }) {
    return IssueAttachment(
      id: id is int? ? id : this.id,
      issueId: issueId ?? this.issueId,
      uploadedByUserId: uploadedByUserId ?? this.uploadedByUserId,
      attachmentType: attachmentType ?? this.attachmentType,
      storagePath: storagePath ?? this.storagePath,
      publicUrl: publicUrl ?? this.publicUrl,
      mimeType: mimeType ?? this.mimeType,
      byteSize: byteSize ?? this.byteSize,
      capturedAt: capturedAt ?? this.capturedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
