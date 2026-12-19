import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../client.dart';
import 'resident_auth_service.dart';

/// Error categories surfaced when detecting device GPS location.
enum LocationFailureKind {
  serviceDisabled,
  permissionDenied,
  permissionDeniedForever,
  timeout,
  unavailable,
}

/// Meaningful accuracy guidance tiers based on horizontal GPS accuracy (meters).
enum LocationAccuracyTier {
  excellent,
  good,
  moderate,
  poor,
  veryPoor,
}

/// Progress update emitted while acquiring and refining a GPS fix.
class LocationFixProgress {
  const LocationFixProgress({
    required this.message,
    this.bestAccuracyMeters,
    this.samplesReceived = 0,
  });

  final String message;
  final double? bestAccuracyMeters;
  final int samplesReceived;
}

/// Typed exception for GPS acquisition errors with actionable user guidance.
class LocationDetectionException implements Exception {
  const LocationDetectionException(this.kind, this.message);

  final LocationFailureKind kind;
  final String message;

  @override
  String toString() => message;
}

/// Structured administrative address parsed from reverse geocoding.
class ReverseGeocodedAddress {
  const ReverseGeocodedAddress({
    required this.village,
    required this.mandal,
    required this.district,
    required this.state,
    required this.pinCode,
    required this.nearbyAddress,
    required this.succeeded,
    this.rawDisplayName,
    this.rawAddressJson,
    this.errorMessage,
  });

  final String village;
  final String mandal;
  final String district;
  final String state;
  final String pinCode;
  final String nearbyAddress;
  final bool succeeded;
  final String? rawDisplayName;
  final String? rawAddressJson;
  final String? errorMessage;

  bool get hasCompleteAdminFields =>
      village.trim().isNotEmpty &&
      mandal.trim().isNotEmpty &&
      district.trim().isNotEmpty &&
      state.trim().isNotEmpty &&
      pinCode.trim().isNotEmpty;
}

/// Full GPS + administrative location snapshot bound to a reporting draft.
class CapturedLocation {
  const CapturedLocation({
    required this.latitude,
    required this.longitude,
    required this.originalLatitude,
    required this.originalLongitude,
    required this.accuracyMeters,
    required this.capturedAt,
    required this.village,
    required this.mandal,
    required this.district,
    required this.state,
    required this.pinCode,
    required this.nearbyAddress,
    this.landmark = '',
    this.manuallyCorrected = false,
    this.adminFieldsManuallyEdited = false,
    this.userSelectedPin = false,
    this.reducedPrecisionPermission = false,
    this.reverseGeocodingSucceeded = true,
    this.reverseGeocodingError,
    this.rawDisplayName,
    this.rawAddressJson,
  });

  final double latitude;
  final double longitude;
  final double originalLatitude;
  final double originalLongitude;
  final double accuracyMeters;
  final DateTime capturedAt;
  final String village;
  final String mandal;
  final String district;
  final String state;
  final String pinCode;
  final String nearbyAddress;
  final String landmark;
  final bool manuallyCorrected;
  final bool adminFieldsManuallyEdited;
  final bool userSelectedPin;
  final bool reducedPrecisionPermission;
  final bool reverseGeocodingSucceeded;
  final String? reverseGeocodingError;
  final String? rawDisplayName;
  final String? rawAddressJson;

  /// Human-readable source of active issue coordinates.
  String get coordinateSourceLabel =>
      userSelectedPin ? 'User Map Pin (GPS Preserved)' : 'GPS-Derived';

  /// Human-readable provenance of administrative location details.
  String get addressSourceLabel {
    if (adminFieldsManuallyEdited && !reverseGeocodingSucceeded) {
      return 'Manually Entered';
    }
    if (adminFieldsManuallyEdited) {
      return 'Geocoded + Manually Edited';
    }
    if (reverseGeocodingSucceeded) {
      return 'OpenStreetMap Geocoded';
    }
    return 'Not Geocoded';
  }

  /// Classifies [accuracyMeters] into UI guidance tiers.
  static LocationAccuracyTier classifyAccuracy(double meters) {
    if (meters <= 10) return LocationAccuracyTier.excellent;
    if (meters <= 25) return LocationAccuracyTier.good;
    if (meters <= 50) return LocationAccuracyTier.moderate;
    if (meters <= 100) return LocationAccuracyTier.poor;
    return LocationAccuracyTier.veryPoor;
  }

  LocationAccuracyTier get accuracyTier => classifyAccuracy(accuracyMeters);

  /// GPS readings worse than 50 meters are poor/very poor.
  bool get isAccuracyPoor => accuracyMeters > 50;

  /// Readings > 100 meters (especially 1km-50km IP geolocation) are unreliable
  /// for pinpointing an issue unless the user manually selects/confirms on map.
  bool get requiresManualVerification => accuracyMeters > 100;

  /// Extremely coarse reading (>= 1,000 m, such as IP-based geolocation).
  bool get isExtremeCoarse => accuracyMeters >= 1000;

  /// Whether administrative fields required for reporting are present.
  bool get hasRequiredAdminFields =>
      village.trim().isNotEmpty &&
      mandal.trim().isNotEmpty &&
      district.trim().isNotEmpty &&
      state.trim().isNotEmpty &&
      pinCode.trim().isNotEmpty &&
      nearbyAddress.trim().isNotEmpty;

  /// Whether the location is trustworthy enough to route and submit.
  bool get isReadyForSubmission =>
      hasRequiredAdminFields &&
      (!requiresManualVerification || manuallyCorrected);

  CapturedLocation copyWith({
    double? latitude,
    double? longitude,
    double? accuracyMeters,
    DateTime? capturedAt,
    String? village,
    String? mandal,
    String? district,
    String? state,
    String? pinCode,
    String? nearbyAddress,
    String? landmark,
    bool? manuallyCorrected,
    bool? adminFieldsManuallyEdited,
    bool? userSelectedPin,
    bool? reducedPrecisionPermission,
    bool? reverseGeocodingSucceeded,
    String? reverseGeocodingError,
    bool clearReverseGeocodingError = false,
    String? rawDisplayName,
    String? rawAddressJson,
  }) {
    return CapturedLocation(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      originalLatitude: originalLatitude,
      originalLongitude: originalLongitude,
      accuracyMeters: accuracyMeters ?? this.accuracyMeters,
      capturedAt: capturedAt ?? this.capturedAt,
      village: village ?? this.village,
      mandal: mandal ?? this.mandal,
      district: district ?? this.district,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      nearbyAddress: nearbyAddress ?? this.nearbyAddress,
      landmark: landmark ?? this.landmark,
      manuallyCorrected: manuallyCorrected ?? this.manuallyCorrected,
      adminFieldsManuallyEdited:
          adminFieldsManuallyEdited ?? this.adminFieldsManuallyEdited,
      userSelectedPin: userSelectedPin ?? this.userSelectedPin,
      reducedPrecisionPermission:
          reducedPrecisionPermission ?? this.reducedPrecisionPermission,
      reverseGeocodingSucceeded:
          reverseGeocodingSucceeded ?? this.reverseGeocodingSucceeded,
      reverseGeocodingError: clearReverseGeocodingError
          ? null
          : (reverseGeocodingError ?? this.reverseGeocodingError),
      rawDisplayName: rawDisplayName ?? this.rawDisplayName,
      rawAddressJson: rawAddressJson ?? this.rawAddressJson,
    );
  }
}

/// Callback signature for reverse geocoding, injectable for unit tests.
typedef ReverseGeocodeCaller =
    Future<ReverseGeocodeResult> Function({
      required double latitude,
      required double longitude,
    });

/// Reverse-geocoding client routed through EcoEra's authenticated Serverpod
/// endpoint so Flutter Web avoids browser CORS restrictions and complies with
/// OpenStreetMap Nominatim policies.
class ReverseGeocodingService {
  ReverseGeocodingService({this.serverCaller});

  final ReverseGeocodeCaller? serverCaller;

  /// Looks up administrative location details for [latitude], [longitude].
  /// Never fabricates fields when lookup fails or returns partial data.
  Future<ReverseGeocodedAddress> reverseGeocode({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final ReverseGeocodeResult result;
      if (serverCaller != null) {
        result = await serverCaller!(latitude: latitude, longitude: longitude);
      } else {
        final resident = await ResidentSessionController.instance
            .ensureAuthenticated();
        if (resident == null) {
          return ReverseGeocodedAddress(
            village: '',
            mandal: '',
            district: '',
            state: '',
            pinCode: '',
            nearbyAddress: '',
            succeeded: false,
            errorMessage:
                ResidentSessionController.instance.errorMessage ??
                'Serverpod connection is required to look up address details. '
                    'You can still enter the area details manually.',
          );
        }
        result = await client.issue.reverseGeocode(
          latitude: latitude,
          longitude: longitude,
        );
      }

      return ReverseGeocodedAddress(
        village: result.village,
        mandal: result.mandal,
        district: result.district,
        state: result.state,
        pinCode: result.pinCode,
        nearbyAddress: result.nearbyAddress,
        succeeded: result.succeeded,
        rawDisplayName: result.rawDisplayName,
        rawAddressJson: result.rawAddressJson,
        errorMessage: result.errorMessage,
      );
    } on IssueException catch (e) {
      return ReverseGeocodedAddress(
        village: '',
        mandal: '',
        district: '',
        state: '',
        pinCode: '',
        nearbyAddress: '',
        succeeded: false,
        errorMessage: e.message,
      );
    } catch (error) {
      return ReverseGeocodedAddress(
        village: '',
        mandal: '',
        district: '',
        state: '',
        pinCode: '',
        nearbyAddress: '',
        succeeded: false,
        errorMessage:
            'Unable to reach EcoEra geocoding service ($error). Please enter '
            'or correct the administrative location manually.',
      );
    }
  }

  /// Parses an OpenStreetMap Nominatim `jsonv2` payload into administrative fields.
  static ReverseGeocodedAddress parseNominatimResponse(String jsonBody) {
    final dynamic decoded;
    try {
      decoded = jsonDecode(jsonBody);
    } catch (_) {
      return const ReverseGeocodedAddress(
        village: '',
        mandal: '',
        district: '',
        state: '',
        pinCode: '',
        nearbyAddress: '',
        succeeded: false,
        errorMessage: 'Malformed reverse-geocoding response.',
      );
    }

    if (decoded is! Map<String, dynamic>) {
      return const ReverseGeocodedAddress(
        village: '',
        mandal: '',
        district: '',
        state: '',
        pinCode: '',
        nearbyAddress: '',
        succeeded: false,
        errorMessage: 'Unexpected reverse-geocoding response format.',
      );
    }

    if (decoded['error'] != null) {
      return ReverseGeocodedAddress(
        village: '',
        mandal: '',
        district: '',
        state: '',
        pinCode: '',
        nearbyAddress: '',
        succeeded: false,
        errorMessage:
            'No address record found for these coordinates (${decoded['error']}).',
      );
    }

    final rawAddress = decoded['address'];
    final address = rawAddress is Map<String, dynamic>
        ? rawAddress
        : const <String, dynamic>{};

    String firstNonEmpty(List<String> keys) {
      for (final key in keys) {
        final value = address[key];
        if (value is String && value.trim().isNotEmpty) {
          return value.trim();
        }
      }
      return '';
    }

    final rawDisplayName = (decoded['display_name'] as String?)?.trim();
    final rawAddressJson = address.isEmpty ? null : jsonEncode(address);

    final stateDistrict = firstNonEmpty(['state_district', 'district']);
    final county = firstNonEmpty(['county']);
    final city = firstNonEmpty(['city']);
    final cityIsDistrictAlias =
        city.isNotEmpty &&
        (city.toLowerCase().contains('district') ||
            (stateDistrict.isNotEmpty && _norm(city) == _norm(stateDistrict)));

    final directLocality = firstNonEmpty([
      'village',
      'hamlet',
      'isolated_dwelling',
      'residential',
      'suburb',
      'neighbourhood',
      'quarter',
      'town',
      'city_district',
      'locality',
    ]);
    final village = directLocality.isNotEmpty
        ? directLocality
        : (!cityIsDistrictAlias ? city : '');

    final explicitSubdivision = firstNonEmpty([
      'subdistrict',
      'tehsil',
      'taluk',
      'mandal',
      'municipality',
      'city_district',
    ]);

    final countyLooksLikeDistrict =
        county.isNotEmpty &&
        (county.toLowerCase().contains('district') ||
            (stateDistrict.isNotEmpty &&
                _norm(county) == _norm(stateDistrict)));

    final mandal = explicitSubdivision.isNotEmpty
        ? explicitSubdivision
        : (!countyLooksLikeDistrict ? county : '');

    final district = stateDistrict.isNotEmpty
        ? stateDistrict
        : (countyLooksLikeDistrict
              ? county
              : (city.isNotEmpty ? city : county));

    final state = firstNonEmpty(['state', 'region']);
    final pinCode = firstNonEmpty(['postcode']);

    final streetParts = [
      firstNonEmpty(['house_number']),
      firstNonEmpty(['road', 'pedestrian', 'footway']),
      firstNonEmpty(['residential', 'neighbourhood', 'suburb', 'locality']),
      firstNonEmpty(['city', 'town', 'village', 'hamlet']),
    ].where((p) => p.isNotEmpty).toList();

    final nearbyAddress = (rawDisplayName != null && rawDisplayName.isNotEmpty)
        ? rawDisplayName
        : streetParts.join(', ');

    final hasAny =
        village.isNotEmpty ||
        mandal.isNotEmpty ||
        district.isNotEmpty ||
        state.isNotEmpty ||
        pinCode.isNotEmpty ||
        nearbyAddress.isNotEmpty;

    return ReverseGeocodeResult(
      village: village,
      mandal: mandal,
      district: district,
      state: state,
      pinCode: pinCode,
      nearbyAddress: nearbyAddress,
      rawDisplayName: rawDisplayName,
      rawAddressJson: rawAddressJson,
      succeeded: hasAny,
      fromCache: false,
    ).let(
      (r) => ReverseGeocodedAddress(
        village: r.village,
        mandal: r.mandal,
        district: r.district,
        state: r.state,
        pinCode: r.pinCode,
        nearbyAddress: r.nearbyAddress,
        rawDisplayName: r.rawDisplayName,
        rawAddressJson: r.rawAddressJson,
        succeeded: r.succeeded,
      ),
    );
  }

  static String _norm(String value) => value
      .toLowerCase()
      .replaceAll(RegExp(r'\bdistrict\b'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

extension _LetExt<T> on T {
  R let<R>(R Function(T value) block) => block(this);
}

/// Platform-aware location abstraction for testability.
abstract interface class LocationPlatformAdapter {
  Future<bool> isLocationServiceEnabled();
  Future<LocationPermission> checkPermission();
  Future<LocationPermission> requestPermission();
  Future<LocationAccuracyStatus> getLocationAccuracy();
  Stream<Position> getPositionStream(LocationSettings settings);
  Future<Position> getCurrentPosition(LocationSettings settings);
}

class GeolocatorPlatformAdapter implements LocationPlatformAdapter {
  const GeolocatorPlatformAdapter();

  @override
  Future<bool> isLocationServiceEnabled() =>
      Geolocator.isLocationServiceEnabled();

  @override
  Future<LocationPermission> checkPermission() => Geolocator.checkPermission();

  @override
  Future<LocationPermission> requestPermission() =>
      Geolocator.requestPermission();

  @override
  Future<LocationAccuracyStatus> getLocationAccuracy() async {
    try {
      return await Geolocator.getLocationAccuracy();
    } catch (_) {
      return LocationAccuracyStatus.precise;
    }
  }

  @override
  Stream<Position> getPositionStream(LocationSettings settings) =>
      Geolocator.getPositionStream(locationSettings: settings);

  @override
  Future<Position> getCurrentPosition(LocationSettings settings) =>
      Geolocator.getCurrentPosition(locationSettings: settings);
}

/// Detects current GPS coordinates via Geolocator, waits for high-accuracy
/// convergence without accepting stale caches, performs controlled retries on
/// poor/transient readings, and resolves administrative info.
class LocationDetectionService {
  LocationDetectionService({
    ReverseGeocodingService? geocodingService,
    LocationPlatformAdapter? platformAdapter,
    DateTime Function()? clock,
    this.defaultMaxAttempts = 2,
    this.defaultRetryDelay = const Duration(milliseconds: 350),
  }) : _geocodingService = geocodingService ?? ReverseGeocodingService(),
       _platform = platformAdapter ?? const GeolocatorPlatformAdapter(),
       _clock = clock ?? (() => DateTime.now().toUtc());

  final ReverseGeocodingService _geocodingService;
  final LocationPlatformAdapter _platform;
  final DateTime Function() _clock;
  final int defaultMaxAttempts;
  final Duration defaultRetryDelay;

  static const Duration _maxPositionAge = Duration(seconds: 30);

  /// Builds platform-appropriate high-accuracy [LocationSettings].
  static LocationSettings buildHighAccuracySettings({
    required bool isWeb,
    required TargetPlatform platform,
    Duration? timeLimit,
  }) {
    if (isWeb) {
      return WebSettings(
        accuracy: LocationAccuracy.best,
        maximumAge: Duration.zero,
        timeLimit: timeLimit,
      );
    }
    if (platform == TargetPlatform.android) {
      return AndroidSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 0,
        intervalDuration: const Duration(seconds: 1),
        forceLocationManager: false,
        timeLimit: timeLimit,
      );
    }
    if (platform == TargetPlatform.iOS || platform == TargetPlatform.macOS) {
      return AppleSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 0,
        activityType: ActivityType.other,
        timeLimit: timeLimit,
      );
    }
    return LocationSettings(
      accuracy: LocationAccuracy.best,
      distanceFilter: 0,
      timeLimit: timeLimit,
    );
  }

  /// Requests permission if needed, checks precise vs approximate permission,
  /// runs controlled acquisition retries when accuracy is poor or a fix fails
  /// transiently, and reverse geocodes without fabricating missing fields.
  Future<CapturedLocation> detectCurrentLocation({
    Duration refineWindow = const Duration(seconds: 10),
    double targetAccuracyMeters = 20,
    int? maxAttempts,
    Duration? retryDelay,
    void Function(LocationFixProgress progress)? onProgress,
  }) async {
    final serviceEnabled = await _platform.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw const LocationDetectionException(
        LocationFailureKind.serviceDisabled,
        'Location services (GPS) are turned off on this device. Please enable '
        'GPS to tag the environmental issue accurately.',
      );
    }

    var permission = await _platform.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await _platform.requestPermission();
      if (permission == LocationPermission.denied) {
        throw const LocationDetectionException(
          LocationFailureKind.permissionDenied,
          'Location permission is required to capture GPS coordinates for '
          'environmental issue reporting.',
        );
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw const LocationDetectionException(
        LocationFailureKind.permissionDeniedForever,
        'Location permission is permanently denied. Please enable location '
        'access for EcoEra in app or browser settings.',
      );
    }

    final accuracyStatus = await _platform.getLocationAccuracy();
    final isReducedPermission =
        !kIsWeb && accuracyStatus == LocationAccuracyStatus.reduced;

    final attempts = maxAttempts ?? defaultMaxAttempts;
    final delay = retryDelay ?? defaultRetryDelay;

    final position = await _acquireWithControlledRetries(
      refineWindow: refineWindow,
      targetAccuracyMeters: targetAccuracyMeters,
      maxAttempts: attempts,
      retryDelay: delay,
      isReducedPermission: isReducedPermission,
      onProgress: onProgress,
    );

    onProgress?.call(
      LocationFixProgress(
        message: 'Looking up village, mandal, district, and PIN code...',
        bestAccuracyMeters: position.accuracy,
        samplesReceived: 1,
      ),
    );

    final capturedAt = position.timestamp.toUtc();
    final geocoded = await _geocodingService.reverseGeocode(
      latitude: position.latitude,
      longitude: position.longitude,
    );

    return CapturedLocation(
      latitude: position.latitude,
      longitude: position.longitude,
      originalLatitude: position.latitude,
      originalLongitude: position.longitude,
      accuracyMeters: position.accuracy,
      capturedAt: capturedAt,
      village: geocoded.village,
      mandal: geocoded.mandal,
      district: geocoded.district,
      state: geocoded.state,
      pinCode: geocoded.pinCode,
      nearbyAddress: geocoded.nearbyAddress,
      reducedPrecisionPermission: isReducedPermission,
      reverseGeocodingSucceeded: geocoded.succeeded,
      reverseGeocodingError: geocoded.errorMessage,
      rawDisplayName: geocoded.rawDisplayName,
      rawAddressJson: geocoded.rawAddressJson,
    );
  }

  /// Reverse-geocodes user-selected map coordinates while preserving the
  /// original GPS audit coordinates, timestamp, and measured GPS accuracy.
  Future<CapturedLocation> updateFromMapSelection(
    CapturedLocation current, {
    required double latitude,
    required double longitude,
  }) async {
    final geocoded = await _geocodingService.reverseGeocode(
      latitude: latitude,
      longitude: longitude,
    );

    return current.copyWith(
      latitude: latitude,
      longitude: longitude,
      village: geocoded.succeeded ? geocoded.village : current.village,
      mandal: geocoded.succeeded ? geocoded.mandal : current.mandal,
      district: geocoded.succeeded ? geocoded.district : current.district,
      state: geocoded.succeeded ? geocoded.state : current.state,
      pinCode: geocoded.succeeded ? geocoded.pinCode : current.pinCode,
      nearbyAddress: geocoded.succeeded
          ? geocoded.nearbyAddress
          : current.nearbyAddress,
      manuallyCorrected: true,
      adminFieldsManuallyEdited: false,
      userSelectedPin: true,
      reverseGeocodingSucceeded: geocoded.succeeded,
      reverseGeocodingError: geocoded.errorMessage,
      clearReverseGeocodingError: geocoded.succeeded,
      rawDisplayName: geocoded.rawDisplayName,
      rawAddressJson: geocoded.rawAddressJson,
    );
  }

  Future<Position> _acquireWithControlledRetries({
    required Duration refineWindow,
    required double targetAccuracyMeters,
    required int maxAttempts,
    required Duration retryDelay,
    required bool isReducedPermission,
    void Function(LocationFixProgress progress)? onProgress,
  }) async {
    Position? bestOverall;
    LocationDetectionException? lastError;

    for (var attempt = 1; attempt <= maxAttempts; attempt++) {
      final window = attempt == 1
          ? refineWindow
          : Duration(
              milliseconds: (refineWindow.inMilliseconds * 0.6).round().clamp(
                50,
                8000,
              ),
            );
      final settings = buildHighAccuracySettings(
        isWeb: kIsWeb,
        platform: defaultTargetPlatform,
        timeLimit: window,
      );

      if (attempt > 1) {
        onProgress?.call(
          LocationFixProgress(
            message: isReducedPermission
                ? 'Retrying location (approximate permission enabled)...'
                : 'Attempt $attempt/$maxAttempts: Waiting for clearer GPS signal...',
            bestAccuracyMeters: bestOverall?.accuracy,
          ),
        );
        if (retryDelay > Duration.zero) {
          await Future<void>.delayed(retryDelay);
        }
      }

      try {
        final candidate = await _acquireBestFreshPosition(
          settings: settings,
          refineWindow: window,
          targetAccuracyMeters: targetAccuracyMeters,
          onProgress: onProgress,
        );
        if (bestOverall == null || candidate.accuracy < bestOverall.accuracy) {
          bestOverall = candidate;
        }
        // Only perform another controlled pass if accuracy is still poor (>50m)
        // or the platform didn't reach precise fix yet.
        if (bestOverall.accuracy <= 50) {
          return bestOverall;
        }
      } on LocationDetectionException catch (err) {
        lastError = err;
        if (err.kind == LocationFailureKind.serviceDisabled ||
            err.kind == LocationFailureKind.permissionDenied ||
            err.kind == LocationFailureKind.permissionDeniedForever) {
          rethrow;
        }
      }
    }

    if (bestOverall != null) {
      return bestOverall;
    }
    throw lastError ??
        const LocationDetectionException(
          LocationFailureKind.unavailable,
          'Unable to acquire a fresh GPS reading. Move outdoors or select '
          'the issue location on the map.',
        );
  }

  Future<Position> _acquireBestFreshPosition({
    required LocationSettings settings,
    required Duration refineWindow,
    required double targetAccuracyMeters,
    void Function(LocationFixProgress progress)? onProgress,
  }) async {
    Position? best;
    var samples = 0;

    onProgress?.call(
      const LocationFixProgress(
        message: 'Acquiring high-accuracy location fix...',
      ),
    );

    final completer = Completer<Position?>();
    StreamSubscription<Position>? subscription;
    final timer = Timer(refineWindow, () {
      if (!completer.isCompleted) {
        completer.complete(best);
      }
    });

    bool isFresh(Position p) {
      final age = _clock().difference(p.timestamp.toUtc());
      return age <= _maxPositionAge;
    }

    try {
      subscription = _platform
          .getPositionStream(settings)
          .listen(
            (pos) {
              if (!isFresh(pos)) return;
              samples += 1;
              if (best == null || pos.accuracy < best!.accuracy) {
                best = pos;
              }
              onProgress?.call(
                LocationFixProgress(
                  message: best!.accuracy <= targetAccuracyMeters
                      ? 'High-accuracy fix locked (±${best!.accuracy.round()} m)'
                      : 'Refining accuracy... best so far ±${best!.accuracy.round()} m',
                  bestAccuracyMeters: best!.accuracy,
                  samplesReceived: samples,
                ),
              );
              if (best!.accuracy <= targetAccuracyMeters &&
                  !completer.isCompleted) {
                completer.complete(best);
              }
            },
            onError: (Object err) {
              if (!completer.isCompleted) {
                if (best != null) {
                  completer.complete(best);
                } else {
                  completer.completeError(err);
                }
              }
            },
            onDone: () {
              if (!completer.isCompleted) {
                completer.complete(best);
              }
            },
          );

      Position? resolved;
      try {
        resolved = await completer.future;
      } catch (_) {
        resolved = best;
      }

      if (resolved != null) {
        return resolved;
      }
    } finally {
      timer.cancel();
      await subscription?.cancel();
    }

    // Fallback to single fresh getCurrentPosition if stream yielded no fix.
    try {
      final fallback = await _platform.getCurrentPosition(settings);
      if (!isFresh(fallback)) {
        throw const LocationDetectionException(
          LocationFailureKind.timeout,
          'Only a stale cached location was available. Please move outdoors '
          'or tap Improve GPS Accuracy.',
        );
      }
      return fallback;
    } on LocationDetectionException {
      rethrow;
    } on TimeoutException {
      throw const LocationDetectionException(
        LocationFailureKind.timeout,
        'Location request timed out. Move to an open area, or tap Retry or '
        'select the location on the map.',
      );
    } catch (error) {
      throw LocationDetectionException(
        LocationFailureKind.unavailable,
        'Could not obtain device location ($error).',
      );
    }
  }
}
