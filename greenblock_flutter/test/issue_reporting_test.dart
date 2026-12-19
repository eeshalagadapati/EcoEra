import 'dart:async';

import 'package:flutter/foundation.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:greenblock/client.dart';
import 'package:greenblock/screens/issues/issue_details_form_screen.dart';
import 'package:greenblock/screens/issues/issue_tracking_screen.dart';
import 'package:greenblock/screens/issues/location_detection_screen.dart';
import 'package:greenblock/screens/issues/submission_confirmation_screen.dart';
import 'package:greenblock/services/issue_reporting_service.dart';
import 'package:greenblock/services/location_service.dart';
import 'package:greenblock/theme/greenblock_theme.dart';
import 'package:greenblock/utils/issue_style.dart';
import 'package:greenblock_client/greenblock_client.dart';

class _FakeLocationPlatform implements LocationPlatformAdapter {
  _FakeLocationPlatform({
    this.serviceEnabled = true,
    this.initialPermission = LocationPermission.whileInUse,
    this.requestedPermission = LocationPermission.whileInUse,
    this.locationAccuracy = LocationAccuracyStatus.precise,
    this.streamPositions = const [],
    this.queuedStreams = const [],
    this.fallbackPosition,
    this.fallbackError,
  });

  bool serviceEnabled;
  LocationPermission initialPermission;
  LocationPermission requestedPermission;
  LocationAccuracyStatus locationAccuracy;
  List<Position> streamPositions;
  List<List<Position>> queuedStreams;
  Position? fallbackPosition;
  Object? fallbackError;
  int streamCalls = 0;

  @override
  Future<bool> isLocationServiceEnabled() async => serviceEnabled;

  @override
  Future<LocationPermission> checkPermission() async => initialPermission;

  @override
  Future<LocationPermission> requestPermission() async => requestedPermission;

  @override
  Future<LocationAccuracyStatus> getLocationAccuracy() async =>
      locationAccuracy;

  @override
  Stream<Position> getPositionStream(LocationSettings settings) {
    final idx = streamCalls;
    streamCalls += 1;
    if (idx < queuedStreams.length) {
      return Stream<Position>.fromIterable(queuedStreams[idx]);
    }
    return Stream<Position>.fromIterable(streamPositions);
  }

  @override
  Future<Position> getCurrentPosition(LocationSettings settings) async {
    if (fallbackError != null) throw fallbackError!;
    return fallbackPosition!;
  }
}

Position _makePosition({
  required double lat,
  required double lng,
  required double accuracy,
  required DateTime timestamp,
}) {
  return Position(
    latitude: lat,
    longitude: lng,
    timestamp: timestamp,
    accuracy: accuracy,
    altitude: 0,
    altitudeAccuracy: 0,
    heading: 0,
    headingAccuracy: 0,
    speed: 0,
    speedAccuracy: 0,
  );
}

final Uint8List _validPng = Uint8List.fromList([
  0x89,
  0x50,
  0x4E,
  0x47,
  0x0D,
  0x0A,
  0x1A,
  0x0A,
  0x00,
  0x00,
  0x00,
  0x0D,
  0x49,
  0x48,
  0x44,
  0x52,
  0x00,
  0x00,
  0x00,
  0x01,
  0x00,
  0x00,
  0x00,
  0x01,
  0x08,
  0x06,
  0x00,
  0x00,
  0x00,
  0x1F,
  0x15,
  0xC4,
  0x89,
  0x00,
  0x00,
  0x00,
  0x0A,
  0x49,
  0x44,
  0x41,
  0x54,
  0x78,
  0x9C,
  0x63,
  0x00,
  0x01,
  0x00,
  0x00,
  0x05,
  0x00,
  0x01,
  0x0D,
  0x0A,
  0x2D,
  0xB4,
  0x00,
  0x00,
  0x00,
  0x00,
  0x49,
  0x45,
  0x4E,
  0x44,
  0xAE,
  0x42,
  0x60,
  0x82,
]);

void main() {
  group('ReverseGeocodingService', () {
    test('parses complete administrative address fields cleanly', () {
      const jsonBody = '''
      {
        "display_name": "Hitech City Main Road, Madhapur, Serilingampally, Hyderabad, Telangana, 500081, India",
        "address": {
          "road": "Hitech City Main Road",
          "suburb": "Madhapur",
          "subdistrict": "Serilingampally",
          "state_district": "Hyderabad",
          "state": "Telangana",
          "postcode": "500081"
        }
      }
      ''';

      final parsed = ReverseGeocodingService.parseNominatimResponse(jsonBody);
      expect(parsed.succeeded, isTrue);
      expect(parsed.village, 'Madhapur');
      expect(parsed.mandal, 'Serilingampally');
      expect(parsed.district, 'Hyderabad');
      expect(parsed.state, 'Telangana');
      expect(parsed.pinCode, '500081');
      expect(parsed.nearbyAddress, contains('Hitech City Main Road'));

      const residentialJson = '''
      {
        "display_name": "Oak Enclave, Medchal mandal, Medchal-Malkajgiri, Telangana, 501401, India",
        "address": {
          "residential": "Oak Enclave",
          "county": "Medchal mandal",
          "state_district": "Medchal-Malkajgiri",
          "state": "Telangana",
          "postcode": "501401"
        }
      }
      ''';
      final parsedResidential = ReverseGeocodingService.parseNominatimResponse(
        residentialJson,
      );
      expect(parsedResidential.village, 'Oak Enclave');
      expect(parsedResidential.mandal, 'Medchal mandal');
      expect(parsedResidential.district, 'Medchal-Malkajgiri');
    });

    test('never fabricates missing fields on partial or error responses', () {
      const partialJson = '{"address": {"state": "Telangana"}}';
      final partial = ReverseGeocodingService.parseNominatimResponse(
        partialJson,
      );
      expect(partial.village, isEmpty);
      expect(partial.mandal, isEmpty);
      expect(partial.district, isEmpty);
      expect(partial.state, 'Telangana');
      expect(partial.hasCompleteAdminFields, isFalse);

      const errorJson = '{"error": "Unable to geocode"}';
      final err = ReverseGeocodingService.parseNominatimResponse(errorJson);
      expect(err.succeeded, isFalse);
      expect(err.errorMessage, contains('Unable to geocode'));
    });

    test('handles Serverpod endpoint failures gracefully', () async {
      final service = ReverseGeocodingService(
        serverCaller: ({required latitude, required longitude}) async {
          throw IssueException(
            code: 'INVALID_COORDINATES',
            message: 'Valid latitude and longitude coordinates are required.',
          );
        },
      );

      final result = await service.reverseGeocode(latitude: 0, longitude: 0);
      expect(result.succeeded, isFalse);
      expect(result.errorMessage, contains('Valid latitude'));
    });
  });

  group('CapturedLocation & Accuracy Tiers', () {
    test('classifies all 5 tiers and enforces manual confirmation >100m', () {
      expect(
        CapturedLocation.classifyAccuracy(8),
        LocationAccuracyTier.excellent,
      );
      expect(CapturedLocation.classifyAccuracy(18), LocationAccuracyTier.good);
      expect(
        CapturedLocation.classifyAccuracy(40),
        LocationAccuracyTier.moderate,
      );
      expect(CapturedLocation.classifyAccuracy(75), LocationAccuracyTier.poor);
      expect(
        CapturedLocation.classifyAccuracy(50000),
        LocationAccuracyTier.veryPoor,
      );

      final coarse = CapturedLocation(
        latitude: 17.6443,
        longitude: 78.4922,
        originalLatitude: 17.6443,
        originalLongitude: 78.4922,
        accuracyMeters: 50000.0,
        capturedAt: DateTime.utc(2026, 12, 19, 10),
        village: 'Madhapur',
        mandal: 'Serilingampally',
        district: 'Hyderabad',
        state: 'Telangana',
        pinCode: '500081',
        nearbyAddress: 'Main Rd',
      );

      expect(coarse.isExtremeCoarse, isTrue);
      expect(coarse.requiresManualVerification, isTrue);
      expect(coarse.isReadyForSubmission, isFalse);

      final pinned = coarse.copyWith(
        latitude: 17.4483,
        longitude: 78.3915,
        manuallyCorrected: true,
        userSelectedPin: true,
      );
      expect(pinned.originalLatitude, 17.6443);
      expect(pinned.originalLongitude, 78.4922);
      expect(pinned.userSelectedPin, isTrue);
      expect(pinned.isReadyForSubmission, isTrue);
    });
  });

  group('LocationDetectionService GPS scenarios', () {
    final now = DateTime.utc(2026, 12, 19, 12, 0);

    ReverseGeocodingService okGeocoder() => ReverseGeocodingService(
      serverCaller: ({required latitude, required longitude}) async =>
          ReverseGeocodeResult(
            village: 'Madhapur',
            mandal: 'Serilingampally',
            district: 'Hyderabad',
            state: 'Telangana',
            pinCode: '500081',
            nearbyAddress: 'Hitech City Main Rd, Madhapur',
            succeeded: true,
            fromCache: false,
          ),
    );

    test(
      'handles disabled services, denied, and deniedForever permissions',
      () async {
        final disabledSvc = LocationDetectionService(
          geocodingService: okGeocoder(),
          platformAdapter: _FakeLocationPlatform(serviceEnabled: false),
        );
        await expectLater(
          disabledSvc.detectCurrentLocation,
          throwsA(
            isA<LocationDetectionException>().having(
              (e) => e.kind,
              'kind',
              LocationFailureKind.serviceDisabled,
            ),
          ),
        );

        final deniedSvc = LocationDetectionService(
          geocodingService: okGeocoder(),
          platformAdapter: _FakeLocationPlatform(
            initialPermission: LocationPermission.denied,
            requestedPermission: LocationPermission.denied,
          ),
        );
        await expectLater(
          deniedSvc.detectCurrentLocation,
          throwsA(
            isA<LocationDetectionException>().having(
              (e) => e.kind,
              'kind',
              LocationFailureKind.permissionDenied,
            ),
          ),
        );

        final deniedForeverSvc = LocationDetectionService(
          geocodingService: okGeocoder(),
          platformAdapter: _FakeLocationPlatform(
            initialPermission: LocationPermission.deniedForever,
          ),
        );
        await expectLater(
          deniedForeverSvc.detectCurrentLocation,
          throwsA(
            isA<LocationDetectionException>().having(
              (e) => e.kind,
              'kind',
              LocationFailureKind.permissionDeniedForever,
            ),
          ),
        );
      },
    );

    test('refines coarse initial reading to accurate fresh GPS fix', () async {
      final service = LocationDetectionService(
        clock: () => now,
        geocodingService: okGeocoder(),
        platformAdapter: _FakeLocationPlatform(
          streamPositions: [
            _makePosition(
              lat: 17.6443,
              lng: 78.4922,
              accuracy: 50000,
              timestamp: now,
            ),
            _makePosition(
              lat: 17.4483,
              lng: 78.3915,
              accuracy: 14,
              timestamp: now,
            ),
          ],
        ),
      );

      final result = await service.detectCurrentLocation(
        refineWindow: const Duration(milliseconds: 200),
      );
      expect(result.accuracyMeters, 14);
      expect(result.latitude, 17.4483);
      expect(result.village, 'Madhapur');
      expect(result.isReadyForSubmission, isTrue);
    });

    test('rejects stale cached coordinates and reports timeout', () async {
      final staleTime = now.subtract(const Duration(minutes: 5));
      final staleService = LocationDetectionService(
        clock: () => now,
        geocodingService: okGeocoder(),
        platformAdapter: _FakeLocationPlatform(
          streamPositions: [
            _makePosition(
              lat: 17.44,
              lng: 78.39,
              accuracy: 10,
              timestamp: staleTime,
            ),
          ],
          fallbackPosition: _makePosition(
            lat: 17.44,
            lng: 78.39,
            accuracy: 10,
            timestamp: staleTime,
          ),
        ),
      );

      await expectLater(
        () => staleService.detectCurrentLocation(
          refineWindow: const Duration(milliseconds: 50),
        ),
        throwsA(
          isA<LocationDetectionException>().having(
            (e) => e.kind,
            'kind',
            LocationFailureKind.timeout,
          ),
        ),
      );

      final timeoutService = LocationDetectionService(
        clock: () => now,
        geocodingService: okGeocoder(),
        platformAdapter: _FakeLocationPlatform(
          fallbackError: TimeoutException('timed out'),
        ),
      );
      await expectLater(
        () => timeoutService.detectCurrentLocation(
          refineWindow: const Duration(milliseconds: 50),
        ),
        throwsA(
          isA<LocationDetectionException>().having(
            (e) => e.kind,
            'kind',
            LocationFailureKind.timeout,
          ),
        ),
      );
    });

    test(
      'updateFromMapSelection re-geocodes pin and preserves original GPS',
      () async {
        final service = LocationDetectionService(
          clock: () => now,
          geocodingService: okGeocoder(),
        );
        final coarse = CapturedLocation(
          latitude: 17.6443,
          longitude: 78.4922,
          originalLatitude: 17.6443,
          originalLongitude: 78.4922,
          accuracyMeters: 50000,
          capturedAt: now,
          village: '',
          mandal: '',
          district: '',
          state: '',
          pinCode: '',
          nearbyAddress: '',
          reverseGeocodingSucceeded: false,
        );

        final updated = await service.updateFromMapSelection(
          coarse,
          latitude: 17.4483,
          longitude: 78.3915,
        );
        expect(updated.latitude, 17.4483);
        expect(updated.longitude, 78.3915);
        expect(updated.originalLatitude, 17.6443);
        expect(updated.originalLongitude, 78.4922);
        expect(updated.userSelectedPin, isTrue);
        expect(updated.manuallyCorrected, isTrue);
        expect(updated.village, 'Madhapur');
        expect(updated.pinCode, '500081');
      },
    );

    test(
      'performs controlled retry when initial fix is poor (>100m) and keeps best reading',
      () async {
        final platform = _FakeLocationPlatform(
          queuedStreams: [
            [
              _makePosition(
                lat: 17.59621,
                lng: 78.48604,
                accuracy: 144,
                timestamp: now,
              ),
            ],
            [
              _makePosition(
                lat: 17.59625,
                lng: 78.48608,
                accuracy: 16,
                timestamp: now,
              ),
            ],
          ],
        );
        final service = LocationDetectionService(
          clock: () => now,
          geocodingService: okGeocoder(),
          platformAdapter: platform,
          defaultMaxAttempts: 2,
          defaultRetryDelay: Duration.zero,
        );

        final res = await service.detectCurrentLocation(
          refineWindow: const Duration(milliseconds: 50),
        );
        expect(platform.streamCalls, 2);
        expect(res.accuracyMeters, 16);
        expect(res.latitude, 17.59625);

        final reducedSvc = LocationDetectionService(
          clock: () => now,
          geocodingService: okGeocoder(),
          platformAdapter: _FakeLocationPlatform(
            locationAccuracy: LocationAccuracyStatus.reduced,
            streamPositions: [
              _makePosition(
                lat: 17.59621,
                lng: 78.48604,
                accuracy: 144,
                timestamp: now,
              ),
            ],
          ),
          defaultMaxAttempts: 1,
          defaultRetryDelay: Duration.zero,
        );
        final reducedRes = await reducedSvc.detectCurrentLocation(
          refineWindow: const Duration(milliseconds: 50),
        );
        expect(reducedRes.reducedPrecisionPermission, !kIsWeb);
      },
    );
  });

  group('URL & platform resolution', () {
    test('rewrites localhost storage URLs to configured client host', () {
      expect(
        IssueStyle.resolveMediaUrl(
          'http://localhost:8085/serverpod_cloud_storage?method=file&path=a.jpg',
          serverHost: 'http://10.0.2.2:8085/',
        ),
        'http://10.0.2.2:8085/serverpod_cloud_storage?method=file&path=a.jpg',
      );
      expect(
        IssueStyle.resolveMediaUrl(
          'https://cdn.example.org/issues/a.jpg',
          serverHost: 'http://10.0.2.2:8085/',
        ),
        'https://cdn.example.org/issues/a.jpg',
      );
    });

    test('resolvePlatformServerUrl maps localhost to 10.0.2.2 on Android', () {
      expect(
        resolvePlatformServerUrl(
          'http://localhost:8085',
          isWeb: false,
          platform: TargetPlatform.android,
        ),
        'http://10.0.2.2:8085',
      );
      expect(
        resolvePlatformServerUrl(
          'http://localhost:8085',
          isWeb: true,
          platform: TargetPlatform.android,
        ),
        'http://localhost:8085',
      );
    });
  });

  group('Issue Reporting UI Screens', () {
    final now = DateTime.utc(2026, 12, 19, 10, 30);

    IssueDetail sampleDetail({
      EnvironmentalIssueStatus status = EnvironmentalIssueStatus.reported,
    }) {
      return IssueDetail(
        issue: EnvironmentalIssue(
          id: 42,
          complaintId: 'ECO-2026-000042',
          userId: 1,
          clientRequestId: 'req-42',
          issueName: 'Blocked storm drain on Market Road',
          category: IssueCategory.drainageAndWastewater,
          description: 'Stormwater drain is clogged with plastic waste.',
          priority: IssuePriority.high,
          suggestedPriority: IssuePriority.high,
          latitude: 17.4483,
          longitude: 78.3915,
          locationAccuracy: 12.0,
          locationCapturedAt: now,
          originalLatitude: 17.4483,
          originalLongitude: 78.3915,
          village: 'Madhapur',
          mandal: 'Serilingampally',
          district: 'Hyderabad',
          state: 'Telangana',
          pinCode: '500081',
          nearbyAddress: 'Market Road, Madhapur',
          landmark: 'Near Bus Stop',
          locationManuallyCorrected: false,
          photoUrl: 'http://localhost:8085/test.jpg',
          photoStoragePath: 'issues/1/test.jpg',
          status: status,
          slaDueAt: now.add(const Duration(hours: 24)),
          createdAt: now,
          updatedAt: now,
        ),
        updates: [
          IssueUpdate(
            issueId: 42,
            status: EnvironmentalIssueStatus.reported,
            title: 'Report Submitted',
            notes: 'Complaint logged inside EcoEra.',
            actorRole: 'resident',
            actorLabel: 'Resident',
            createdAt: now,
          ),
        ],
        attachments: const [],
        isOverdue: false,
      );
    }

    testWidgets(
      'LocationDetectionScreen shows clean location UI without yellow warnings, preserves admin fields, allows village entry, and refreshes GPS',
      (tester) async {
        final photo = CapturedIssuePhoto(
          bytes: _validPng,
          mimeType: 'image/png',
          capturedAt: now,
        );
        final platform = _FakeLocationPlatform(
          streamPositions: [
            _makePosition(
              lat: 17.59621,
              lng: 78.48604,
              accuracy: 144,
              timestamp: now,
            ),
          ],
        );
        final svc = LocationDetectionService(
          clock: () => now,
          platformAdapter: platform,
          defaultMaxAttempts: 1,
          defaultRetryDelay: Duration.zero,
          geocodingService: ReverseGeocodingService(
            serverCaller: ({required latitude, required longitude}) async =>
                ReverseGeocodeResult(
                  village: '',
                  mandal: 'Medchal mandal',
                  district: 'Medchal–Malkajgiri',
                  state: 'Telangana',
                  pinCode: '501401',
                  nearbyAddress:
                      'Medchal mandal, Medchal–Malkajgiri, Telangana, 501401, India',
                  succeeded: true,
                  fromCache: false,
                ),
          ),
        );

        await tester.pumpWidget(
          MaterialApp(
            theme: GreenblockTheme.dark(),
            home: LocationDetectionScreen(
              photo: photo,
              locationService: svc,
            ),
          ),
        );
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pump();

        expect(find.text('Confirm Issue Location'), findsWidgets);
        // Ensure both yellow warning sections are completely absent.
        expect(find.textContaining('Low GPS Accuracy'), findsNothing);
        expect(find.textContaining('Low GPS accuracy'), findsNothing);
        expect(find.textContaining('Very Poor GPS Accuracy'), findsNothing);
        expect(find.textContaining('Poor GPS Accuracy'), findsNothing);
        expect(find.textContaining('Need Review'), findsNothing);
        expect(find.textContaining('Administrative Details'), findsNothing);

        // Measured accuracy and Refresh Location / Improve GPS Accuracy remain.
        expect(find.text('±144 m'), findsOneWidget);
        expect(find.text('Refresh Location'), findsOneWidget);
        expect(find.text('Improve GPS Accuracy'), findsOneWidget);

        await tester.scrollUntilVisible(
          find.text('Village / Locality not identified'),
          220,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Village / Locality not identified'), findsOneWidget);
        expect(find.text('Enter village details'), findsOneWidget);
        expect(find.text('Medchal mandal'), findsOneWidget);
        expect(find.text('Medchal–Malkajgiri'), findsOneWidget);
        expect(find.text('501401'), findsOneWidget);

        // Edit only Village and verify existing Mandal/District/State/PIN remain.
        await tester.tap(find.text('Enter village details'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 250));

        expect(find.text('Edit Location Details'), findsNWidgets(2));
        expect(find.text('Save'), findsOneWidget);
        expect(find.text('Cancel'), findsOneWidget);
        final villageField = find.widgetWithText(
          TextFormField,
          'Village / Locality *',
        );
        await tester.enterText(villageField, 'Kistapur');
        await tester.ensureVisible(find.text('Save'));
        await tester.tap(find.text('Save'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 250));

        expect(find.text('Kistapur'), findsOneWidget);
        expect(find.text('Medchal mandal'), findsOneWidget);
        expect(find.text('501401'), findsOneWidget);
        expect(find.text('Confirm Location & Continue'), findsOneWidget);

        // Refresh GPS with improved signal and verify measured accuracy updates.
        platform.streamPositions = [
          _makePosition(
            lat: 17.59621,
            lng: 78.48604,
            accuracy: 9,
            timestamp: now,
          ),
        ];
        final refreshBtn = find.text('Refresh Location');
        await tester.scrollUntilVisible(
          refreshBtn,
          -220,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(refreshBtn);
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pump();

        expect(find.text('±9 m'), findsOneWidget);
      },
    );

    testWidgets(
      'SubmissionConfirmationScreen shows simplified success without internal authority messages',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: GreenblockTheme.dark(),
            home: SubmissionConfirmationScreen(
              detail: sampleDetail(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Issue Reported Successfully!'), findsOneWidget);
        expect(
          find.textContaining('helping make your community cleaner and safer'),
          findsOneWidget,
        );
        expect(find.text('ECO-2026-000042'), findsOneWidget);
        expect(find.text('Blocked storm drain on Market Road'), findsOneWidget);

        // Ensure zero authority-assignment messages appear anywhere.
        expect(find.textContaining('Authority'), findsNothing);
        expect(find.textContaining('authority'), findsNothing);
        expect(find.textContaining('Routing'), findsNothing);
        expect(find.textContaining('routing'), findsNothing);

        await tester.scrollUntilVisible(
          find.text('Track Complaint'),
          250,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Track Complaint'), findsOneWidget);
      },
    );

    testWidgets(
      'IssueTrackingScreen renders simplified timeline with zero authority UI',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: GreenblockTheme.light(),
            home: IssueTrackingScreen(
              issueId: 42,
              initialDetail: sampleDetail(),
            ),
          ),
        );
        await tester.pump();

        expect(find.text('ECO-2026-000042'), findsWidgets);
        expect(find.textContaining('Authority'), findsNothing);
        expect(find.textContaining('authority'), findsNothing);
        await tester.ensureVisible(
          find.text('Chronological Activity Timeline'),
        );
        expect(find.text('Chronological Activity Timeline'), findsOneWidget);
        expect(find.text('Report Submitted'), findsOneWidget);
        expect(find.text('Complaint Acknowledged'), findsOneWidget);
        expect(find.text('Work Started'), findsOneWidget);
        await tester.ensureVisible(find.text('Resolved'));
        expect(find.text('Resolution Evidence Submitted'), findsOneWidget);
        expect(find.text('Resolved'), findsOneWidget);
        expect(find.text('Complaint Closed'), findsOneWidget);
      },
    );

    testWidgets(
      'IssueDetailsFormScreen validates missing fields before submission',
      (tester) async {
        final photo = CapturedIssuePhoto(
          bytes: _validPng,
          mimeType: 'image/png',
          capturedAt: now,
        );
        final location = CapturedLocation(
          latitude: 17.4483,
          longitude: 78.3915,
          originalLatitude: 17.4483,
          originalLongitude: 78.3915,
          accuracyMeters: 12.0,
          capturedAt: now,
          village: 'Madhapur',
          mandal: 'Serilingampally',
          district: 'Hyderabad',
          state: 'Telangana',
          pinCode: '500081',
          nearbyAddress: 'Hitech City Main Rd',
        );

        await tester.pumpWidget(
          MaterialApp(
            theme: GreenblockTheme.light(),
            home: IssueDetailsFormScreen(
              photo: photo,
              initialLocation: location,
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));

        final submitButton = find.text('SUBMIT REPORT');
        await tester.ensureVisible(submitButton);
        await tester.tap(submitButton);
        await tester.pump();

        expect(find.text('Please enter a concise issue name.'), findsOneWidget);
        expect(
          find.text('Please describe the environmental problem.'),
          findsOneWidget,
        );
        expect(find.text('SUBMIT TO MUNICIPAL AUTHORITY'), findsNothing);
      },
    );
  });
}
