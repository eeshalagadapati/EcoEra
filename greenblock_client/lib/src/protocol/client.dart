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
import 'dart:async' as _ida;
import 'package:greenblock_client/src/protocol/auth/auth_session_result.dart'
    as _irij7qo8;
import 'package:greenblock_client/src/protocol/game/complete_mission_result.dart'
    as _ih43fu2i;
import 'package:greenblock_client/src/protocol/game/neighbor.dart' as _iv0k2hca;
import 'package:greenblock_client/src/protocol/game/neighborhood_snapshot.dart'
    as _i4ugne65;
import 'package:greenblock_client/src/protocol/issues/create_issue_request.dart'
    as _i2gzt4w2;
import 'package:greenblock_client/src/protocol/issues/issue_category_info.dart'
    as _irurxu8a;
import 'package:greenblock_client/src/protocol/issues/issue_detail.dart'
    as _ido6xyo0;
import 'package:greenblock_client/src/protocol/issues/issue_status.dart'
    as _i54573et;
import 'package:greenblock_client/src/protocol/issues/issue_update.dart'
    as _iu14dl9o;
import 'package:greenblock_client/src/protocol/issues/reverse_geocode_result.dart'
    as _ijon9mp7;
import 'package:greenblock_client/src/protocol/issues/upload_preparation_result.dart'
    as _icbzqw8f;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Authentication endpoint connecting resident profiles to Serverpod sessions.
/// {@category Endpoint}
class EndpointAuth extends _isc.EndpointRef {
  EndpointAuth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auth';

  /// Authenticates as an existing neighbourhood resident profile and returns
  /// a bearer session token.
  _ida.Future<_irij7qo8.AuthSessionResult> signInAsResident({
    int? neighborId,
    String? handle,
  }) => caller.callServerEndpoint<_irij7qo8.AuthSessionResult>(
    'auth',
    'signInAsResident',
    {
      'neighborId': neighborId,
      'handle': handle,
    },
  );

  /// Registers a new resident profile and issues an authenticated session.
  _ida.Future<_irij7qo8.AuthSessionResult> joinAndSignIn({
    required String displayName,
    required String street,
  }) => caller.callServerEndpoint<_irij7qo8.AuthSessionResult>(
    'auth',
    'joinAndSignIn',
    {
      'displayName': displayName,
      'street': street,
    },
  );

  /// Returns the currently authenticated resident profile, or null if signed out.
  _ida.Future<_iv0k2hca.Neighbor?> currentResident() =>
      caller.callServerEndpoint<_iv0k2hca.Neighbor?>(
        'auth',
        'currentResident',
        {},
      );

  /// Revokes the active session token on the server.
  _ida.Future<void> signOut() => caller.callServerEndpoint<void>(
    'auth',
    'signOut',
    {},
  );
}

/// Backend endpoint for the Greenblock neighbourhood sustainability game.
/// {@category Endpoint}
class EndpointGame extends _isc.EndpointRef {
  EndpointGame(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'game';

  /// Returns missions, active player state, leaderboard, totals, and activity.
  _ida.Future<_i4ugne65.NeighborhoodSnapshot> getSnapshot({int? neighborId}) =>
      caller.callServerEndpoint<_i4ugne65.NeighborhoodSnapshot>(
        'game',
        'getSnapshot',
        {'neighborId': neighborId},
      );

  /// Marks a mission complete for a neighbour and awards authoritative points.
  _ida.Future<_ih43fu2i.CompleteMissionResult> completeMission({
    required int neighborId,
    required int missionId,
    String? note,
  }) => caller.callServerEndpoint<_ih43fu2i.CompleteMissionResult>(
    'game',
    'completeMission',
    {
      'neighborId': neighborId,
      'missionId': missionId,
      'note': note,
    },
  );

  /// Creates a new neighbour profile on the board so a player can join by name.
  _ida.Future<_iv0k2hca.Neighbor> joinNeighborhood({
    required String displayName,
    required String street,
  }) => caller.callServerEndpoint<_iv0k2hca.Neighbor>(
    'game',
    'joinNeighborhood',
    {
      'displayName': displayName,
      'street': street,
    },
  );
}

/// Authenticated endpoint for EcoEra resident environmental issue reporting
/// and complaint status tracking.
/// {@category Endpoint}
class EndpointIssue extends _isc.EndpointRef {
  EndpointIssue(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'issue';

  /// Returns all selectable environmental issue categories and metadata.
  _ida.Future<List<_irurxu8a.IssueCategoryInfo>> getCategories() =>
      caller.callServerEndpoint<List<_irurxu8a.IssueCategoryInfo>>(
        'issue',
        'getCategories',
        {},
      );

  /// Reverse-geocodes [latitude] and [longitude] through OpenStreetMap
  /// Nominatim on the server, avoiding browser CORS limits and enforcing
  /// rate-limiting, caching, and Nominatim User-Agent policies.
  _ida.Future<_ijon9mp7.ReverseGeocodeResult> reverseGeocode({
    required double latitude,
    required double longitude,
  }) => caller.callServerEndpoint<_ijon9mp7.ReverseGeocodeResult>(
    'issue',
    'reverseGeocode',
    {
      'latitude': latitude,
      'longitude': longitude,
    },
  );

  /// Authorizes and creates a direct upload description for an evidence photo.
  _ida.Future<_icbzqw8f.UploadPreparationResult> preparePhotoUpload({
    required int contentLength,
    required String mimeType,
  }) => caller.callServerEndpoint<_icbzqw8f.UploadPreparationResult>(
    'issue',
    'preparePhotoUpload',
    {
      'contentLength': contentLength,
      'mimeType': mimeType,
    },
  );

  /// Validates and persists an environmental issue report in [EnvironmentalIssueStatus.reported]
  /// with idempotency protection and initial activity timeline record.
  _ida.Future<_ido6xyo0.IssueDetail> createIssue(
    _i2gzt4w2.CreateIssueRequest request,
  ) => caller.callServerEndpoint<_ido6xyo0.IssueDetail>(
    'issue',
    'createIssue',
    {'request': request},
  );

  /// Advances a complaint's lifecycle status through authorized reviewer or
  /// verifier scopes, preventing residents from self-verifying resolutions.
  _ida.Future<_ido6xyo0.IssueDetail> updateEnvironmentalIssueStatus({
    required int issueId,
    required _i54573et.EnvironmentalIssueStatus targetStatus,
    String? notes,
    String? evidenceUrl,
  }) => caller.callServerEndpoint<_ido6xyo0.IssueDetail>(
    'issue',
    'updateEnvironmentalIssueStatus',
    {
      'issueId': issueId,
      'targetStatus': targetStatus,
      'notes': notes,
      'evidenceUrl': evidenceUrl,
    },
  );

  /// Lists all environmental issues submitted by the authenticated resident.
  /// Never exposes issues belonging to other residents.
  _ida.Future<List<_ido6xyo0.IssueDetail>> getMyIssues({String? filterKey}) =>
      caller.callServerEndpoint<List<_ido6xyo0.IssueDetail>>(
        'issue',
        'getMyIssues',
        {'filterKey': filterKey},
      );

  /// Fetches a single issue by database ID if the caller is authorized.
  _ida.Future<_ido6xyo0.IssueDetail> getIssueById({required int issueId}) =>
      caller.callServerEndpoint<_ido6xyo0.IssueDetail>(
        'issue',
        'getIssueById',
        {'issueId': issueId},
      );

  /// Fetches a single issue by complaint reference ID if authorized.
  _ida.Future<_ido6xyo0.IssueDetail> getIssueByComplaintId({
    required String complaintId,
  }) => caller.callServerEndpoint<_ido6xyo0.IssueDetail>(
    'issue',
    'getIssueByComplaintId',
    {'complaintId': complaintId},
  );

  /// Fetches chronological status history for an authorized issue.
  _ida.Future<List<_iu14dl9o.IssueUpdate>> getIssueHistory({
    required int issueId,
  }) => caller.callServerEndpoint<List<_iu14dl9o.IssueUpdate>>(
    'issue',
    'getIssueHistory',
    {'issueId': issueId},
  );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointAuth auth = EndpointAuth(this);

  late final EndpointGame game = EndpointGame(this);

  late final EndpointIssue issue = EndpointIssue(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'auth': auth,
    'game': game,
    'issue': issue,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
