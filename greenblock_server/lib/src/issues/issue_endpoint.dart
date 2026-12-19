import 'package:serverpod/serverpod.dart';

import '../auth/auth_service.dart';
import '../generated/protocol.dart';
import 'issue_catalog.dart';
import 'reverse_geocoding_service.dart';

/// Authenticated endpoint for EcoEra resident environmental issue reporting
/// and complaint status tracking.
class IssueEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const int _maxPhotoBytes = 10 * 1024 * 1024;
  static const Set<String> _allowedMimeTypes = {
    'image/jpeg',
    'image/jpg',
    'image/png',
    'image/webp',
  };

  /// Returns all selectable environmental issue categories and metadata.
  Future<List<IssueCategoryInfo>> getCategories(Session session) async {
    return kIssueCategories;
  }

  /// Reverse-geocodes [latitude] and [longitude] through OpenStreetMap
  /// Nominatim on the server, avoiding browser CORS limits and enforcing
  /// rate-limiting, caching, and Nominatim User-Agent policies.
  Future<ReverseGeocodeResult> reverseGeocode(
    Session session, {
    required double latitude,
    required double longitude,
  }) async {
    requireAuthenticatedResidentId(session);
    return ServerReverseGeocodingService.instance.reverseGeocode(
      latitude: latitude,
      longitude: longitude,
    );
  }

  /// Authorizes and creates a direct upload description for an evidence photo.
  Future<UploadPreparationResult> preparePhotoUpload(
    Session session, {
    required int contentLength,
    required String mimeType,
  }) async {
    final residentId = requireAuthenticatedResidentId(session);

    if (contentLength <= 0 || contentLength > _maxPhotoBytes) {
      throw IssueException(
        code: 'INVALID_PHOTO_SIZE',
        message: 'Photograph must be between 1 byte and 10 MB.',
      );
    }

    final normalizedMime = mimeType.trim().toLowerCase();
    if (!_allowedMimeTypes.contains(normalizedMime)) {
      throw IssueException(
        code: 'INVALID_PHOTO_TYPE',
        message: 'Only JPEG, PNG, and WebP photographs are supported.',
      );
    }

    final ext = switch (normalizedMime) {
      'image/png' => 'png',
      'image/webp' => 'webp',
      _ => 'jpg',
    };
    final storagePath = 'issues/$residentId/${const Uuid().v4()}.$ext';

    final uploadDescription = await session.storage.createUploadDescription(
      storageId: 'public',
      path: storagePath,
      options: UploadOptions(
        contentLength: contentLength,
        maxFileSize: _maxPhotoBytes,
        preventOverwrite: true,
        metadata: FileMetadata(contentType: normalizedMime),
      ),
    );

    return UploadPreparationResult(
      storagePath: storagePath,
      uploadDescription: uploadDescription,
      publicUrl: '',
    );
  }

  /// Validates and persists an environmental issue report in [EnvironmentalIssueStatus.reported]
  /// with idempotency protection and initial activity timeline record.
  Future<IssueDetail> createIssue(
    Session session,
    CreateIssueRequest request,
  ) async {
    final residentId = requireAuthenticatedResidentId(session);

    final resident = await Neighbor.db.findById(session, residentId);
    if (resident == null) {
      throw IssueException(
        code: 'PROFILE_NOT_FOUND',
        message: 'Authenticated resident profile was not found.',
      );
    }

    final clientRequestId = request.clientRequestId.trim();
    if (clientRequestId.isEmpty || clientRequestId.length > 80) {
      throw IssueException(
        code: 'INVALID_REQUEST_ID',
        message: 'A valid client request identifier is required.',
      );
    }

    // Idempotency guard: return the existing complaint if already submitted.
    final existing = await EnvironmentalIssue.db.findFirstRow(
      session,
      where: (t) =>
          t.userId.equals(residentId) &
          t.clientRequestId.equals(clientRequestId),
    );
    if (existing != null) {
      return _buildIssueDetail(session, existing);
    }

    final issueName = request.issueName.trim();
    if (issueName.length < 5 || issueName.length > 120) {
      throw IssueException(
        code: 'INVALID_ISSUE_NAME',
        message: 'Issue name must be between 5 and 120 characters.',
      );
    }

    final description = request.description.trim();
    if (description.length < 15 || description.length > 2000) {
      throw IssueException(
        code: 'INVALID_DESCRIPTION',
        message: 'Issue description must be between 15 and 2000 characters.',
      );
    }

    ServerReverseGeocodingService.validateCoordinates(
      request.latitude,
      request.longitude,
    );
    ServerReverseGeocodingService.validateCoordinates(
      request.originalLatitude,
      request.originalLongitude,
    );
    if (request.locationAccuracy.isNaN ||
        request.locationAccuracy.isInfinite ||
        request.locationAccuracy < 0) {
      throw IssueException(
        code: 'INVALID_ACCURACY',
        message: 'Location accuracy must be a valid non-negative number.',
      );
    }
    if (request.locationAccuracy > 100 && !request.locationManuallyCorrected) {
      throw IssueException(
        code: 'UNRELIABLE_LOCATION',
        message:
            'GPS accuracy (±${request.locationAccuracy.round()} m) is too low '
            'to submit reliably. Improve GPS accuracy or manually select the '
            'exact issue location on the map.',
      );
    }

    final village = _requireField(
      request.village,
      'Village or locality',
      maxLength: 100,
    );
    final mandal = _requireField(
      request.mandal,
      'Mandal or sub-district',
      maxLength: 100,
    );
    final district = _requireField(
      request.district,
      'District',
      maxLength: 100,
    );
    final state = _requireField(request.state, 'State', maxLength: 100);
    final pinCode = _requireField(request.pinCode, 'PIN Code', maxLength: 16);
    final nearbyAddress = _requireField(
      request.nearbyAddress,
      'Nearby address',
      maxLength: 300,
    );
    final rawLandmark = request.landmark?.trim();
    final landmark = (rawLandmark == null || rawLandmark.isEmpty)
        ? null
        : rawLandmark;
    if (landmark != null && landmark.length > 160) {
      throw IssueException(
        code: 'INVALID_LANDMARK',
        message: 'Landmark must be 160 characters or fewer.',
      );
    }

    final storagePath = request.photoStoragePath.trim();
    if (!storagePath.startsWith('issues/$residentId/')) {
      throw IssueException(
        code: 'INVALID_PHOTO_PATH',
        message: 'Photograph path does not belong to the authenticated user.',
      );
    }

    if (request.photoByteSize <= 0 || request.photoByteSize > _maxPhotoBytes) {
      throw IssueException(
        code: 'INVALID_PHOTO_SIZE',
        message: 'Photograph size must be between 1 byte and 10 MB.',
      );
    }

    final normalizedMime = request.photoMimeType.trim().toLowerCase();
    if (!_allowedMimeTypes.contains(normalizedMime)) {
      throw IssueException(
        code: 'INVALID_PHOTO_TYPE',
        message: 'Unsupported photograph MIME type.',
      );
    }

    var fileReady = await session.storage.fileExists(
      storageId: 'public',
      path: storagePath,
    );
    if (!fileReady) {
      fileReady = await session.storage.verifyUpload(
        storageId: 'public',
        path: storagePath,
      );
    }
    if (!fileReady) {
      throw IssueException(
        code: 'PHOTO_NOT_VERIFIED',
        message:
            'Evidence photograph upload could not be verified. Please retry.',
      );
    }

    final publicUri = await session.storage.publicDownloadUrl(
      storageId: 'public',
      path: storagePath,
    );

    final categoryInfo = categoryInfoFor(request.category);
    late EnvironmentalIssue savedIssue;

    await session.db.transaction((transaction) async {
      final duplicate = await EnvironmentalIssue.db.findFirstRow(
        session,
        where: (t) =>
            t.userId.equals(residentId) &
            t.clientRequestId.equals(clientRequestId),
        transaction: transaction,
      );
      if (duplicate != null) {
        savedIssue = duplicate;
        return;
      }

      final now = DateTime.now().toUtc();
      final slaDueAt = now.add(Duration(hours: categoryInfo.defaultSlaHours));

      // Insert with temporary complaint reference, then assign deterministic
      // human-readable complaint ID inside the transaction.
      final inserted = await EnvironmentalIssue.db.insertRow(
        session,
        EnvironmentalIssue(
          complaintId: 'TMP-${const Uuid().v4()}',
          userId: residentId,
          clientRequestId: clientRequestId,
          issueName: issueName,
          category: request.category,
          description: description,
          priority: request.requestedPriority,
          suggestedPriority: categoryInfo.suggestedPriority,
          latitude: request.latitude,
          longitude: request.longitude,
          locationAccuracy: request.locationAccuracy,
          locationCapturedAt: request.locationCapturedAt.toUtc(),
          originalLatitude: request.originalLatitude,
          originalLongitude: request.originalLongitude,
          village: village,
          mandal: mandal,
          district: district,
          state: state,
          pinCode: pinCode,
          nearbyAddress: nearbyAddress,
          landmark: landmark,
          locationManuallyCorrected: request.locationManuallyCorrected,
          photoUrl: publicUri.toString(),
          photoStoragePath: storagePath,
          status: EnvironmentalIssueStatus.reported,
          slaDueAt: slaDueAt,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      final complaintId =
          'ECO-${now.year}-${inserted.id!.toString().padLeft(6, '0')}';

      savedIssue = await EnvironmentalIssue.db.updateRow(
        session,
        inserted.copyWith(
          complaintId: complaintId,
          status: EnvironmentalIssueStatus.reported,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await IssueAttachment.db.insertRow(
        session,
        IssueAttachment(
          issueId: savedIssue.id!,
          uploadedByUserId: residentId,
          attachmentType: 'initial_evidence',
          storagePath: storagePath,
          publicUrl: publicUri.toString(),
          mimeType: normalizedMime,
          byteSize: request.photoByteSize,
          capturedAt: request.locationCapturedAt.toUtc(),
          createdAt: now,
        ),
        transaction: transaction,
      );

      await IssueUpdate.db.insertRow(
        session,
        IssueUpdate(
          issueId: savedIssue.id!,
          status: EnvironmentalIssueStatus.reported,
          title: 'Report Submitted',
          notes:
              'Complaint $complaintId submitted inside EcoEra with GPS-tagged '
              'photographic evidence ($village, $district).',
          actorUserId: residentId,
          actorRole: 'resident',
          actorLabel: 'Resident',
          evidenceUrl: publicUri.toString(),
          createdAt: now,
        ),
        transaction: transaction,
      );
    });

    return _buildIssueDetail(session, savedIssue);
  }

  /// Advances a complaint's lifecycle status through authorized reviewer or
  /// verifier scopes, preventing residents from self-verifying resolutions.
  Future<IssueDetail> updateEnvironmentalIssueStatus(
    Session session, {
    required int issueId,
    required EnvironmentalIssueStatus targetStatus,
    String? notes,
    String? evidenceUrl,
  }) async {
    final actorId = requireAuthenticatedResidentId(session);
    final scopes = session.authenticated?.scopes ?? const <Scope>{};
    final isReviewer =
        scopes.contains(const Scope('reviewer')) ||
        scopes.contains(const Scope('verifier'));
    if (!isReviewer) {
      throw IssueException(
        code: 'FORBIDDEN',
        message:
            'Reviewer authorization is required to update complaint progress.',
      );
    }

    if (targetStatus == EnvironmentalIssueStatus.resolved &&
        !scopes.contains(const Scope('verifier'))) {
      throw IssueException(
        code: 'VERIFIER_REQUIRED',
        message:
            'Independent verification authorization is required to mark an '
            'issue resolved.',
      );
    }

    final issue = await EnvironmentalIssue.db.findById(session, issueId);
    if (issue == null) {
      throw IssueException(
        code: 'NOT_FOUND',
        message: 'Complaint #$issueId was not found.',
      );
    }

    if (!_isValidTransition(issue.status, targetStatus)) {
      throw IssueException(
        code: 'INVALID_STATUS_TRANSITION',
        message:
            'Cannot transition complaint from ${issue.status.name} to '
            '${targetStatus.name}.',
      );
    }

    final cleanNotes = notes?.trim();
    if (targetStatus == EnvironmentalIssueStatus.resolutionSubmitted &&
        (cleanNotes == null || cleanNotes.isEmpty) &&
        (evidenceUrl == null || evidenceUrl.trim().isEmpty)) {
      throw IssueException(
        code: 'EVIDENCE_REQUIRED',
        message: 'Resolution notes or evidence are required.',
      );
    }

    final now = DateTime.now().toUtc();
    late EnvironmentalIssue updatedIssue;

    await session.db.transaction((transaction) async {
      updatedIssue = await EnvironmentalIssue.db.updateRow(
        session,
        issue.copyWith(
          status: targetStatus,
          resolvedAt:
              targetStatus == EnvironmentalIssueStatus.resolutionSubmitted
              ? now
              : issue.resolvedAt,
          verifiedAt: targetStatus == EnvironmentalIssueStatus.resolved
              ? now
              : issue.verifiedAt,
          closedAt: targetStatus == EnvironmentalIssueStatus.closed
              ? now
              : issue.closedAt,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await IssueUpdate.db.insertRow(
        session,
        IssueUpdate(
          issueId: issueId,
          status: targetStatus,
          title: _titleForStatus(targetStatus),
          notes: (cleanNotes == null || cleanNotes.isEmpty) ? null : cleanNotes,
          actorUserId: actorId,
          actorRole: targetStatus == EnvironmentalIssueStatus.resolved
              ? 'verifier'
              : 'reviewer',
          actorLabel: targetStatus == EnvironmentalIssueStatus.resolved
              ? 'Resolution Verifier'
              : 'EcoEra Operations',
          evidenceUrl: evidenceUrl?.trim().isEmpty == true
              ? null
              : evidenceUrl?.trim(),
          createdAt: now,
        ),
        transaction: transaction,
      );
    });

    return _buildIssueDetail(session, updatedIssue);
  }

  /// Lists all environmental issues submitted by the authenticated resident.
  /// Never exposes issues belonging to other residents.
  Future<List<IssueDetail>> getMyIssues(
    Session session, {
    String? filterKey,
  }) async {
    final residentId = requireAuthenticatedResidentId(session);
    final normalizedFilter = (filterKey ?? 'all').trim().toLowerCase();

    final issues = await EnvironmentalIssue.db.find(
      session,
      where: (t) => t.userId.equals(residentId),
      orderBy: (t) => t.createdAt.desc(),
    );

    final now = DateTime.now().toUtc();
    final filtered = issues.where((issue) {
      return switch (normalizedFilter) {
        'all' || '' => true,
        'reported' => issue.status == EnvironmentalIssueStatus.reported,
        'acknowledged' => issue.status == EnvironmentalIssueStatus.acknowledged,
        'in_progress' ||
        'inprogress' => issue.status == EnvironmentalIssueStatus.inProgress,
        'resolved' =>
          issue.status == EnvironmentalIssueStatus.resolutionSubmitted ||
              issue.status == EnvironmentalIssueStatus.resolved ||
              issue.status == EnvironmentalIssueStatus.closed,
        'overdue' => _isIssueOverdue(issue, now),
        _ => true,
      };
    }).toList();

    return Future.wait(
      filtered.map((issue) => _buildIssueDetail(session, issue)),
    );
  }

  /// Fetches a single issue by database ID if the caller is authorized.
  Future<IssueDetail> getIssueById(
    Session session, {
    required int issueId,
  }) async {
    final issue = await EnvironmentalIssue.db.findById(session, issueId);
    if (issue == null) {
      throw IssueException(
        code: 'NOT_FOUND',
        message: 'Complaint #$issueId was not found.',
      );
    }
    _authorizeIssueRead(session, issue);
    return _buildIssueDetail(session, issue);
  }

  /// Fetches a single issue by complaint reference ID if authorized.
  Future<IssueDetail> getIssueByComplaintId(
    Session session, {
    required String complaintId,
  }) async {
    final cleaned = complaintId.trim();
    final issue = await EnvironmentalIssue.db.findFirstRow(
      session,
      where: (t) => t.complaintId.equals(cleaned),
    );
    if (issue == null) {
      throw IssueException(
        code: 'NOT_FOUND',
        message: 'Complaint $cleaned was not found.',
      );
    }
    _authorizeIssueRead(session, issue);
    return _buildIssueDetail(session, issue);
  }

  /// Fetches chronological status history for an authorized issue.
  Future<List<IssueUpdate>> getIssueHistory(
    Session session, {
    required int issueId,
  }) async {
    final issue = await EnvironmentalIssue.db.findById(session, issueId);
    if (issue == null) {
      throw IssueException(
        code: 'NOT_FOUND',
        message: 'Complaint #$issueId was not found.',
      );
    }
    _authorizeIssueRead(session, issue);
    return IssueUpdate.db.find(
      session,
      where: (t) => t.issueId.equals(issueId),
      orderBy: (t) => t.createdAt.asc(),
    );
  }

  void _authorizeIssueRead(Session session, EnvironmentalIssue issue) {
    final residentId = requireAuthenticatedResidentId(session);
    final scopes = session.authenticated?.scopes ?? const <Scope>{};
    if (scopes.contains(const Scope('reviewer')) ||
        scopes.contains(const Scope('verifier'))) {
      return;
    }
    if (issue.userId != residentId) {
      throw IssueException(
        code: 'FORBIDDEN',
        message: 'You are not authorized to access this complaint.',
      );
    }
  }

  Future<IssueDetail> _buildIssueDetail(
    Session session,
    EnvironmentalIssue issue,
  ) async {
    final updates = await IssueUpdate.db.find(
      session,
      where: (t) => t.issueId.equals(issue.id!),
      orderBy: (t) => t.createdAt.asc(),
    );
    final attachments = await IssueAttachment.db.find(
      session,
      where: (t) => t.issueId.equals(issue.id!),
      orderBy: (t) => t.createdAt.asc(),
    );

    return IssueDetail(
      issue: issue,
      updates: updates,
      attachments: attachments,
      isOverdue: _isIssueOverdue(issue, DateTime.now().toUtc()),
    );
  }

  bool _isValidTransition(
    EnvironmentalIssueStatus from,
    EnvironmentalIssueStatus to,
  ) {
    return switch (from) {
      EnvironmentalIssueStatus.reported =>
        to == EnvironmentalIssueStatus.acknowledged,
      EnvironmentalIssueStatus.acknowledged =>
        to == EnvironmentalIssueStatus.inProgress,
      EnvironmentalIssueStatus.inProgress =>
        to == EnvironmentalIssueStatus.resolutionSubmitted,
      EnvironmentalIssueStatus.resolutionSubmitted =>
        to == EnvironmentalIssueStatus.resolved,
      EnvironmentalIssueStatus.resolved =>
        to == EnvironmentalIssueStatus.closed,
      EnvironmentalIssueStatus.closed => false,
    };
  }

  String _titleForStatus(EnvironmentalIssueStatus status) {
    return switch (status) {
      EnvironmentalIssueStatus.reported => 'Report Submitted',
      EnvironmentalIssueStatus.acknowledged => 'Complaint Acknowledged',
      EnvironmentalIssueStatus.inProgress => 'Work Started',
      EnvironmentalIssueStatus.resolutionSubmitted =>
        'Resolution Evidence Submitted',
      EnvironmentalIssueStatus.resolved => 'Issue Resolved',
      EnvironmentalIssueStatus.closed => 'Complaint Closed',
    };
  }

  bool _isIssueOverdue(EnvironmentalIssue issue, DateTime now) {
    final due = issue.slaDueAt;
    if (due == null) return false;
    final terminalOrResolved =
        issue.status == EnvironmentalIssueStatus.resolutionSubmitted ||
        issue.status == EnvironmentalIssueStatus.resolved ||
        issue.status == EnvironmentalIssueStatus.closed;
    return !terminalOrResolved && now.isAfter(due);
  }

  String _requireField(String raw, String label, {required int maxLength}) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      throw IssueException(
        code: 'MISSING_FIELD',
        message: '$label is required.',
      );
    }
    if (trimmed.length > maxLength) {
      throw IssueException(
        code: 'FIELD_TOO_LONG',
        message: '$label must be $maxLength characters or fewer.',
      );
    }
    return trimmed;
  }
}
