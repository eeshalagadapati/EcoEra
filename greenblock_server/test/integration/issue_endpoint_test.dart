import 'dart:typed_data';

import 'package:greenblock_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Issue endpoint', (sessionBuilder, endpoints) {
    test('rejects unauthenticated access to IssueEndpoint', () async {
      await expectLater(
        () => endpoints.issue.getMyIssues(sessionBuilder),
        throwsA(anything),
      );
    });

    test(
      'creates issue with REPORTED status, prevents duplicates, isolates access, and transitions status cleanly',
      () async {
        // Seed and sign in real resident profiles via AuthEndpoint.
        final auth1 = await endpoints.auth.signInAsResident(sessionBuilder);
        final auth2 = await endpoints.auth.joinAndSignIn(
          sessionBuilder,
          displayName: 'Audit Resident Two',
          street: 'Oak Lane',
        );

        final residentAuth = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            '${auth1.neighbor.id!}',
            {const Scope('resident')},
          ),
        );
        final otherResidentAuth = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            '${auth2.neighbor.id!}',
            {const Scope('resident')},
          ),
        );

        final categories = await endpoints.issue.getCategories(residentAuth);
        expect(categories.length, 9);

        final prep = await endpoints.issue.preparePhotoUpload(
          residentAuth,
          contentLength: 16,
          mimeType: 'image/jpeg',
        );
        expect(prep.storagePath, startsWith('issues/${auth1.neighbor.id!}/'));

        // Simulate completed upload in storage for integration test.
        final session = residentAuth.build();
        await session.storage.storeFile(
          storageId: 'public',
          path: prep.storagePath,
          byteData: ByteData(16),
        );

        final request = CreateIssueRequest(
          clientRequestId: 'req-test-001',
          issueName: 'Overflowing bin near Madhapur Metro',
          category: IssueCategory.overflowingGarbageBins,
          description:
              'Community garbage bin is overflowing onto the footpath for 2 days.',
          requestedPriority: IssuePriority.medium,
          latitude: 17.4483,
          longitude: 78.3915,
          originalLatitude: 17.4483,
          originalLongitude: 78.3915,
          locationAccuracy: 12.0,
          locationCapturedAt: DateTime.now().toUtc(),
          village: 'Madhapur',
          mandal: 'Serilingampally',
          district: 'Hyderabad',
          state: 'Telangana',
          pinCode: '500081',
          nearbyAddress: 'Hitech City Main Rd, Madhapur',
          landmark: 'Near Metro Pillar C1745',
          locationManuallyCorrected: false,
          photoStoragePath: prep.storagePath,
          photoByteSize: 16,
          photoMimeType: 'image/jpeg',
        );

        final created = await endpoints.issue.createIssue(
          residentAuth,
          request,
        );
        expect(created.issue.complaintId, startsWith('ECO-'));
        expect(created.issue.status, EnvironmentalIssueStatus.reported);
        expect(created.issue.priority, IssuePriority.medium);
        expect(created.updates.length, 1);
        expect(created.updates.first.status, EnvironmentalIssueStatus.reported);
        expect(created.updates.first.title, 'Report Submitted');

        // Idempotent retry with same clientRequestId returns same complaint.
        final duplicate = await endpoints.issue.createIssue(
          residentAuth,
          request,
        );
        expect(duplicate.issue.id, created.issue.id);
        expect(duplicate.issue.complaintId, created.issue.complaintId);

        // My Reports lists the issue for owner only.
        final myIssues = await endpoints.issue.getMyIssues(residentAuth);
        expect(myIssues.length, 1);
        final reportedFiltered = await endpoints.issue.getMyIssues(
          residentAuth,
          filterKey: 'reported',
        );
        expect(reportedFiltered.length, 1);

        final otherIssues = await endpoints.issue.getMyIssues(
          otherResidentAuth,
        );
        expect(otherIssues, isEmpty);

        // Another resident cannot read the complaint by ID.
        await expectLater(
          () => endpoints.issue.getIssueById(
            otherResidentAuth,
            issueId: created.issue.id!,
          ),
          throwsA(isA<IssueException>()),
        );

        // Regular residents cannot arbitrarily alter complaint status.
        await expectLater(
          () => endpoints.issue.updateEnvironmentalIssueStatus(
            residentAuth,
            issueId: created.issue.id!,
            targetStatus: EnvironmentalIssueStatus.acknowledged,
          ),
          throwsA(isA<IssueException>()),
        );

        // Reviewer advances workflow and verifier confirms resolution.
        final reviewerAuth = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            '99',
            {const Scope('reviewer')},
          ),
        );
        final verifierAuth = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            '100',
            {const Scope('reviewer'), const Scope('verifier')},
          ),
        );

        await endpoints.issue.updateEnvironmentalIssueStatus(
          reviewerAuth,
          issueId: created.issue.id!,
          targetStatus: EnvironmentalIssueStatus.acknowledged,
          notes: 'Complaint logged and acknowledged.',
        );
        await endpoints.issue.updateEnvironmentalIssueStatus(
          reviewerAuth,
          issueId: created.issue.id!,
          targetStatus: EnvironmentalIssueStatus.inProgress,
          notes: 'Cleanup work started.',
        );
        final submittedRes = await endpoints.issue
            .updateEnvironmentalIssueStatus(
              reviewerAuth,
              issueId: created.issue.id!,
              targetStatus: EnvironmentalIssueStatus.resolutionSubmitted,
              notes: 'Bin cleared and area disinfected.',
            );
        expect(
          submittedRes.issue.status,
          EnvironmentalIssueStatus.resolutionSubmitted,
        );
        expect(submittedRes.issue.verifiedAt, isNull);

        // Non-verifier reviewer cannot mark resolved.
        await expectLater(
          () => endpoints.issue.updateEnvironmentalIssueStatus(
            reviewerAuth,
            issueId: created.issue.id!,
            targetStatus: EnvironmentalIssueStatus.resolved,
          ),
          throwsA(isA<IssueException>()),
        );

        final resolved = await endpoints.issue.updateEnvironmentalIssueStatus(
          verifierAuth,
          issueId: created.issue.id!,
          targetStatus: EnvironmentalIssueStatus.resolved,
          notes: 'Spot check confirmed clean footpath.',
        );
        expect(resolved.issue.status, EnvironmentalIssueStatus.resolved);
        expect(resolved.issue.verifiedAt, isNotNull);

        final closed = await endpoints.issue.updateEnvironmentalIssueStatus(
          reviewerAuth,
          issueId: created.issue.id!,
          targetStatus: EnvironmentalIssueStatus.closed,
          notes: 'Complaint closed.',
        );
        expect(closed.issue.status, EnvironmentalIssueStatus.closed);
        expect(closed.updates.length, 6);
      },
    );

    test(
      'rejects unreliable coarse GPS unless manually verified on map',
      () async {
        final auth = await endpoints.auth.signInAsResident(sessionBuilder);
        final residentAuth = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            '${auth.neighbor.id!}',
            {const Scope('resident')},
          ),
        );

        final prep = await endpoints.issue.preparePhotoUpload(
          residentAuth,
          contentLength: 16,
          mimeType: 'image/jpeg',
        );
        final session = residentAuth.build();
        await session.storage.storeFile(
          storageId: 'public',
          path: prep.storagePath,
          byteData: ByteData(16),
        );

        final unverifiedCoarse = CreateIssueRequest(
          clientRequestId: 'req-coarse-unverified',
          issueName: 'Unverified 50km IP location complaint',
          category: IssueCategory.roadsideLittering,
          description: 'Litter spotted near junction requiring pickup.',
          requestedPriority: IssuePriority.low,
          latitude: 17.6443,
          longitude: 78.4922,
          originalLatitude: 17.6443,
          originalLongitude: 78.4922,
          locationAccuracy: 50000,
          locationCapturedAt: DateTime.now().toUtc(),
          village: 'Madhapur',
          mandal: 'Serilingampally',
          district: 'Hyderabad',
          state: 'Telangana',
          pinCode: '500081',
          nearbyAddress: 'Main Road',
          locationManuallyCorrected: false,
          photoStoragePath: prep.storagePath,
          photoByteSize: 16,
          photoMimeType: 'image/jpeg',
        );

        await expectLater(
          () => endpoints.issue.createIssue(residentAuth, unverifiedCoarse),
          throwsA(
            isA<IssueException>().having(
              (e) => e.code,
              'code',
              'UNRELIABLE_LOCATION',
            ),
          ),
        );

        // Once the resident pins the exact spot on the map, submission
        // succeeds while preserving original coarse GPS for audit.
        final verifiedPin = CreateIssueRequest(
          clientRequestId: 'req-coarse-pinned',
          issueName: 'Pinned location issue after coarse IP estimate',
          category: IssueCategory.overflowingGarbageBins,
          description: 'Overflowing bin confirmed by manual map pin.',
          requestedPriority: IssuePriority.medium,
          latitude: 17.4483,
          longitude: 78.3915,
          originalLatitude: 17.6443,
          originalLongitude: 78.4922,
          locationAccuracy: 50000,
          locationCapturedAt: DateTime.now().toUtc(),
          village: 'Madhapur',
          mandal: 'Serilingampally',
          district: 'Hyderabad',
          state: 'Telangana',
          pinCode: '500081',
          nearbyAddress: 'Hitech City Main Rd, Madhapur',
          locationManuallyCorrected: true,
          photoStoragePath: prep.storagePath,
          photoByteSize: 16,
          photoMimeType: 'image/jpeg',
        );

        final saved = await endpoints.issue.createIssue(
          residentAuth,
          verifiedPin,
        );
        expect(saved.issue.status, EnvironmentalIssueStatus.reported);
        expect(saved.issue.locationManuallyCorrected, isTrue);
        expect(saved.issue.latitude, 17.4483);
        expect(saved.issue.originalLatitude, 17.6443);

        await expectLater(
          () => endpoints.issue.reverseGeocode(
            residentAuth,
            latitude: 0,
            longitude: 0,
          ),
          throwsA(
            isA<IssueException>().having(
              (e) => e.code,
              'code',
              'INVALID_COORDINATES',
            ),
          ),
        );
      },
    );
  });
}
