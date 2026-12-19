import 'dart:async';

import 'package:greenblock_server/src/generated/protocol.dart';
import 'package:greenblock_server/src/issues/reverse_geocoding_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:test/test.dart';

void main() {
  group('ServerReverseGeocodingService', () {
    test(
      'parses Indian administrative fields and avoids county=district trap',
      () {
        const body = '''
      {
        "display_name": "Main Rd, Kokapet, Gandipet, Rangareddy District, Telangana, 500075, India",
        "address": {
          "road": "Main Rd",
          "village": "Kokapet",
          "subdistrict": "Gandipet",
          "county": "Rangareddy District",
          "state_district": "Rangareddy",
          "state": "Telangana",
          "postcode": "500075"
        }
      }
      ''';

        final parsed = ServerReverseGeocodingService.parseNominatimPayload(
          body,
        );
        expect(parsed.succeeded, isTrue);
        expect(parsed.village, 'Kokapet');
        expect(parsed.mandal, 'Gandipet');
        expect(parsed.district, 'Rangareddy');
        expect(parsed.state, 'Telangana');
        expect(parsed.pinCode, '500075');
        expect(parsed.rawDisplayName, contains('Kokapet'));
        expect(parsed.rawAddressJson, contains('subdistrict'));

        // When subdistrict is omitted and county says "Medchal District", do not
        // blindly treat county as Mandal.
        const countyAsDistrictBody = '''
      {
        "display_name": "ORR Exit, Telangana, India",
        "address": {
          "county": "Medchal District",
          "state": "Telangana"
        }
      }
      ''';
        final parsedDistrictOnly =
            ServerReverseGeocodingService.parseNominatimPayload(
              countyAsDistrictBody,
            );
        expect(parsedDistrictOnly.mandal, isEmpty);
        expect(parsedDistrictOnly.district, 'Medchal District');
        expect(parsedDistrictOnly.village, isEmpty);
        expect(parsedDistrictOnly.pinCode, isEmpty);

        // Extracts OSM `residential` as locality and leaves `village` empty when
        // only mandal + state_district exist without inventing a village name.
        const residentialBody = '''
      {
        "display_name": "Green Park Enclave, Medchal mandal, Medchal-Malkajgiri, Telangana, 501401, India",
        "address": {
          "residential": "Green Park Enclave",
          "county": "Medchal mandal",
          "state_district": "Medchal-Malkajgiri",
          "state": "Telangana",
          "postcode": "501401"
        }
      }
      ''';
        final parsedResidential =
            ServerReverseGeocodingService.parseNominatimPayload(
              residentialBody,
            );
        expect(parsedResidential.village, 'Green Park Enclave');
        expect(parsedResidential.mandal, 'Medchal mandal');
        expect(parsedResidential.district, 'Medchal-Malkajgiri');

        const missingVillageBody = '''
      {
        "display_name": "Medchal mandal, Medchal-Malkajgiri, Telangana, 501401, India",
        "address": {
          "county": "Medchal mandal",
          "state_district": "Medchal-Malkajgiri",
          "state": "Telangana",
          "postcode": "501401"
        }
      }
      ''';
        final parsedMissingVillage =
            ServerReverseGeocodingService.parseNominatimPayload(
              missingVillageBody,
            );
        expect(parsedMissingVillage.village, isEmpty);
        expect(parsedMissingVillage.mandal, 'Medchal mandal');
        expect(parsedMissingVillage.district, 'Medchal-Malkajgiri');
        expect(parsedMissingVillage.pinCode, '501401');
        expect(parsedMissingVillage.succeeded, isTrue);
      },
    );

    test('rejects invalid coordinates cleanly', () async {
      final service = ServerReverseGeocodingService(
        httpClient: MockClient((_) async => http.Response('{}', 200)),
      );

      await expectLater(
        () => service.reverseGeocode(latitude: 0, longitude: 0),
        throwsA(
          isA<IssueException>().having(
            (e) => e.code,
            'code',
            'INVALID_COORDINATES',
          ),
        ),
      );
      await expectLater(
        () => service.reverseGeocode(latitude: 95, longitude: 78),
        throwsA(isA<IssueException>()),
      );
    });

    test('caches valid lookups and handles HTTP/timeout errors safely', () async {
      var hits = 0;
      final okService = ServerReverseGeocodingService(
        minRequestInterval: Duration.zero,
        httpClient: MockClient((req) async {
          hits += 1;
          expect(req.headers['User-Agent'], contains('EcoEra-Greenblock'));
          return http.Response(
            '{"display_name":"Madhapur","address":{"suburb":"Madhapur","state_district":"Hyderabad","state":"Telangana","postcode":"500081"}}',
            200,
          );
        }),
      );

      final first = await okService.reverseGeocode(
        latitude: 17.4483,
        longitude: 78.3915,
      );
      final second = await okService.reverseGeocode(
        latitude: 17.44831,
        longitude: 78.39151,
      );
      expect(first.succeeded, isTrue);
      expect(first.fromCache, isFalse);
      expect(second.fromCache, isTrue);
      expect(hits, 1);

      final errService = ServerReverseGeocodingService(
        minRequestInterval: Duration.zero,
        httpClient: MockClient((_) async => http.Response('rate limited', 429)),
      );
      final limited = await errService.reverseGeocode(
        latitude: 17.5,
        longitude: 78.5,
      );
      expect(limited.succeeded, isFalse);
      expect(limited.errorMessage, contains('rate limit'));

      final timeoutService = ServerReverseGeocodingService(
        minRequestInterval: Duration.zero,
        httpClient: MockClient((_) => throw TimeoutException('slow')),
      );
      final timedOut = await timeoutService.reverseGeocode(
        latitude: 17.6,
        longitude: 78.6,
      );
      expect(timedOut.succeeded, isFalse);
      expect(timedOut.errorMessage, contains('timed out'));
    });
  });
}
