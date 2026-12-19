import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../generated/protocol.dart';

class _CachedGeocodeEntry {
  _CachedGeocodeEntry({
    required this.result,
    required this.cachedAt,
  });

  final ReverseGeocodeResult result;
  final DateTime cachedAt;
}

/// Server-side OpenStreetMap Nominatim reverse-geocoding service with
/// validation, compliant User-Agent identification, rate throttling, and
/// short-lived caching.
class ServerReverseGeocodingService {
  ServerReverseGeocodingService({
    http.Client? httpClient,
    this.cacheTtl = const Duration(minutes: 15),
    this.minRequestInterval = const Duration(milliseconds: 1100),
  }) : _httpClient = httpClient ?? http.Client();

  static final ServerReverseGeocodingService instance =
      ServerReverseGeocodingService();

  final http.Client _httpClient;
  final Duration cacheTtl;
  final Duration minRequestInterval;
  final Map<String, _CachedGeocodeEntry> _cache = {};

  DateTime? _lastOutboundRequestAt;
  Future<void> _throttleChain = Future<void>.value();

  /// Reverse-geocodes [latitude], [longitude] securely on the backend.
  /// Throws [IssueException] if coordinates are invalid.
  Future<ReverseGeocodeResult> reverseGeocode({
    required double latitude,
    required double longitude,
  }) async {
    validateCoordinates(latitude, longitude);

    final cacheKey =
        '${latitude.toStringAsFixed(4)},${longitude.toStringAsFixed(4)}';
    final now = DateTime.now().toUtc();
    final cached = _cache[cacheKey];
    if (cached != null && now.difference(cached.cachedAt) < cacheTtl) {
      return cached.result.copyWith(fromCache: true);
    }

    final uri = Uri.https('nominatim.openstreetmap.org', '/reverse', {
      'format': 'jsonv2',
      'lat': latitude.toStringAsFixed(6),
      'lon': longitude.toStringAsFixed(6),
      'addressdetails': '1',
      'zoom': '18',
    });

    try {
      final response = await _runThrottled(() {
        return _httpClient
            .get(
              uri,
              headers: const {
                'User-Agent':
                    'EcoEra-Greenblock/1.0 (civic-issue-reporting; serverpod)',
                'Accept': 'application/json',
                'Accept-Language': 'en',
              },
            )
            .timeout(const Duration(seconds: 10));
      });

      if (response.statusCode == 429) {
        return ReverseGeocodeResult(
          village: '',
          mandal: '',
          district: '',
          state: '',
          pinCode: '',
          nearbyAddress: '',
          succeeded: false,
          fromCache: false,
          errorMessage:
              'Reverse-geocoding service is temporarily busy (rate limit). '
              'Wait a moment and retry, or enter area details manually.',
        );
      }

      if (response.statusCode != 200) {
        return ReverseGeocodeResult(
          village: '',
          mandal: '',
          district: '',
          state: '',
          pinCode: '',
          nearbyAddress: '',
          succeeded: false,
          fromCache: false,
          errorMessage:
              'Reverse-geocoding service returned HTTP ${response.statusCode}. '
              'Please enter or verify area details manually.',
        );
      }

      final parsed = parseNominatimPayload(response.body);
      if (parsed.succeeded) {
        if (_cache.length >= 500) {
          _cache.remove(_cache.keys.first);
        }
        _cache[cacheKey] = _CachedGeocodeEntry(
          result: parsed,
          cachedAt: DateTime.now().toUtc(),
        );
      }
      return parsed;
    } on TimeoutException {
      return ReverseGeocodeResult(
        village: '',
        mandal: '',
        district: '',
        state: '',
        pinCode: '',
        nearbyAddress: '',
        succeeded: false,
        fromCache: false,
        errorMessage:
            'Reverse-geocoding timed out after 10 seconds. Coordinates are '
            'preserved; please enter area details manually or retry.',
      );
    } catch (error) {
      return ReverseGeocodeResult(
        village: '',
        mandal: '',
        district: '',
        state: '',
        pinCode: '',
        nearbyAddress: '',
        succeeded: false,
        fromCache: false,
        errorMessage:
            'Reverse-geocoding request failed ($error). Please enter or '
            'correct the administrative location manually.',
      );
    }
  }

  Future<T> _runThrottled<T>(Future<T> Function() action) {
    final completer = Completer<T>();
    _throttleChain = _throttleChain.then((_) async {
      final last = _lastOutboundRequestAt;
      if (last != null) {
        final elapsed = DateTime.now().toUtc().difference(last);
        if (elapsed < minRequestInterval) {
          await Future<void>.delayed(minRequestInterval - elapsed);
        }
      }
      _lastOutboundRequestAt = DateTime.now().toUtc();
      try {
        completer.complete(await action());
      } catch (e, st) {
        completer.completeError(e, st);
      }
    });
    return completer.future;
  }

  /// Validates that coordinates are finite, in range, and non-null-island.
  static void validateCoordinates(double lat, double lng) {
    if (lat.isNaN ||
        lat.isInfinite ||
        lng.isNaN ||
        lng.isInfinite ||
        lat < -90 ||
        lat > 90 ||
        lng < -180 ||
        lng > 180 ||
        (lat == 0 && lng == 0)) {
      throw IssueException(
        code: 'INVALID_COORDINATES',
        message: 'Valid latitude and longitude coordinates are required.',
      );
    }
  }

  /// Parses an OpenStreetMap Nominatim `jsonv2` response into EcoEra's
  /// administrative location fields without inventing missing values.
  static ReverseGeocodeResult parseNominatimPayload(String jsonBody) {
    final dynamic decoded;
    try {
      decoded = jsonDecode(jsonBody);
    } catch (_) {
      return ReverseGeocodeResult(
        village: '',
        mandal: '',
        district: '',
        state: '',
        pinCode: '',
        nearbyAddress: '',
        succeeded: false,
        fromCache: false,
        errorMessage: 'Malformed reverse-geocoding response.',
      );
    }

    if (decoded is! Map<String, dynamic>) {
      return ReverseGeocodeResult(
        village: '',
        mandal: '',
        district: '',
        state: '',
        pinCode: '',
        nearbyAddress: '',
        succeeded: false,
        fromCache: false,
        errorMessage: 'Unexpected reverse-geocoding response format.',
      );
    }

    if (decoded['error'] != null) {
      return ReverseGeocodeResult(
        village: '',
        mandal: '',
        district: '',
        state: '',
        pinCode: '',
        nearbyAddress: '',
        succeeded: false,
        fromCache: false,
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

    // Regional naming nuance: in India, Nominatim sometimes puts the district
    // inside `county` (e.g. "Rangareddy District"). Avoid treating `county` as
    // a Mandal when it mirrors `state_district` or explicitly names a district.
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
      errorMessage: hasAny
          ? null
          : 'No administrative details were returned for these coordinates.',
    );
  }

  static String _norm(String value) => value
      .toLowerCase()
      .replaceAll(RegExp(r'\bdistrict\b'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
