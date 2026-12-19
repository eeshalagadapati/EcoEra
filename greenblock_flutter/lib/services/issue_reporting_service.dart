import 'dart:typed_data';

import 'package:greenblock_client/greenblock_client.dart';

import '../client.dart';
import 'location_service.dart';
import 'resident_auth_service.dart';

/// Captures a confirmed in-app photograph for an active reporting session.
class CapturedIssuePhoto {
  const CapturedIssuePhoto({
    required this.bytes,
    required this.mimeType,
    required this.capturedAt,
  });

  final Uint8List bytes;
  final String mimeType;
  final DateTime capturedAt;
}

/// Service bridging EcoEra's Issue Reporting UI with Serverpod endpoints and
/// Serverpod cloud storage.
class IssueReportingService {
  IssueReportingService._();

  static final IssueReportingService instance = IssueReportingService._();

  Future<void> _ensureAuth() async {
    final resident = await ResidentSessionController.instance
        .ensureAuthenticated();
    if (resident == null) {
      throw StateError(
        ResidentSessionController.instance.errorMessage ??
            'Could not establish an authenticated EcoEra resident session.',
      );
    }
  }

  /// Fetches selectable issue categories from Serverpod.
  Future<List<IssueCategoryInfo>> fetchCategories() async {
    await _ensureAuth();
    return client.issue.getCategories();
  }

  /// Uploads the evidence photograph to Serverpod storage and submits the
  /// complaint using an idempotent [clientRequestId].
  Future<IssueDetail> submitIssue({
    required String clientRequestId,
    required String issueName,
    required IssueCategory category,
    required String description,
    required IssuePriority requestedPriority,
    required CapturedLocation location,
    required CapturedIssuePhoto photo,
    String? existingUploadedStoragePath,
    void Function(String storagePath)? onPhotoUploaded,
  }) async {
    await _ensureAuth();

    var storagePath = existingUploadedStoragePath;
    if (storagePath == null || storagePath.isEmpty) {
      final prep = await client.issue.preparePhotoUpload(
        contentLength: photo.bytes.length,
        mimeType: photo.mimeType,
      );

      final uploader = FileUploader(prep.uploadDescription);
      final uploaded = await uploader.uploadByteData(
        ByteData.sublistView(photo.bytes),
      );
      if (!uploaded) {
        throw StateError(
          'Failed to upload the evidence photograph to EcoEra storage. '
          'Please check your connection and try again.',
        );
      }
      storagePath = prep.storagePath;
      onPhotoUploaded?.call(storagePath);
    }

    final request = CreateIssueRequest(
      clientRequestId: clientRequestId,
      issueName: issueName.trim(),
      category: category,
      description: description.trim(),
      requestedPriority: requestedPriority,
      latitude: location.latitude,
      longitude: location.longitude,
      originalLatitude: location.originalLatitude,
      originalLongitude: location.originalLongitude,
      locationAccuracy: location.accuracyMeters,
      locationCapturedAt: location.capturedAt.toUtc(),
      village: location.village.trim(),
      mandal: location.mandal.trim(),
      district: location.district.trim(),
      state: location.state.trim(),
      pinCode: location.pinCode.trim(),
      nearbyAddress: location.nearbyAddress.trim(),
      landmark: location.landmark.trim().isEmpty
          ? null
          : location.landmark.trim(),
      locationManuallyCorrected: location.manuallyCorrected,
      photoStoragePath: storagePath,
      photoByteSize: photo.bytes.length,
      photoMimeType: photo.mimeType,
    );

    return client.issue.createIssue(request);
  }

  /// Lists complaints reported by the currently authenticated resident.
  Future<List<IssueDetail>> fetchMyIssues({String filterKey = 'all'}) async {
    await _ensureAuth();
    return client.issue.getMyIssues(filterKey: filterKey);
  }

  /// Fetches full complaint detail and timeline by database ID.
  Future<IssueDetail> fetchIssueById(int issueId) async {
    await _ensureAuth();
    return client.issue.getIssueById(issueId: issueId);
  }
}
