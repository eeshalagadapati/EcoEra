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
import 'package:greenblock_server/src/generated/issues/create_issue_request.dart'
    as _i3l9g7zf;
import 'package:greenblock_server/src/generated/issues/issue_status.dart'
    as _ijghz04q;
import 'package:serverpod/serverpod.dart' as _is;
import '../auth/auth_endpoint.dart' as _iiznyhpe;
import '../game/game_endpoint.dart' as _im5t12sm;
import '../issues/issue_endpoint.dart' as _i2bx2j6j;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'auth': _iiznyhpe.AuthEndpoint()
        ..initialize(
          server,
          'auth',
          null,
        ),
      'game': _im5t12sm.GameEndpoint()
        ..initialize(
          server,
          'game',
          null,
        ),
      'issue': _i2bx2j6j.IssueEndpoint()
        ..initialize(
          server,
          'issue',
          null,
        ),
    };
    connectors['auth'] = _is.EndpointConnector(
      name: 'auth',
      endpoint: endpoints['auth']!,
      methodConnectors: {
        'signInAsResident': _is.MethodConnector(
          name: 'signInAsResident',
          params: {
            'neighborId': _is.ParameterDescription(
              name: 'neighborId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'handle': _is.ParameterDescription(
              name: 'handle',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iiznyhpe.AuthEndpoint)
                  .signInAsResident(
                    session,
                    neighborId: params['neighborId'],
                    handle: params['handle'],
                  ),
        ),
        'joinAndSignIn': _is.MethodConnector(
          name: 'joinAndSignIn',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'street': _is.ParameterDescription(
              name: 'street',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['auth'] as _iiznyhpe.AuthEndpoint).joinAndSignIn(
                    session,
                    displayName: params['displayName'],
                    street: params['street'],
                  ),
        ),
        'currentResident': _is.MethodConnector(
          name: 'currentResident',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iiznyhpe.AuthEndpoint)
                  .currentResident(session),
        ),
        'signOut': _is.MethodConnector(
          name: 'signOut',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iiznyhpe.AuthEndpoint).signOut(
                session,
              ),
        ),
      },
    );
    connectors['game'] = _is.EndpointConnector(
      name: 'game',
      endpoint: endpoints['game']!,
      methodConnectors: {
        'getSnapshot': _is.MethodConnector(
          name: 'getSnapshot',
          params: {
            'neighborId': _is.ParameterDescription(
              name: 'neighborId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['game'] as _im5t12sm.GameEndpoint).getSnapshot(
                    session,
                    neighborId: params['neighborId'],
                  ),
        ),
        'completeMission': _is.MethodConnector(
          name: 'completeMission',
          params: {
            'neighborId': _is.ParameterDescription(
              name: 'neighborId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'missionId': _is.ParameterDescription(
              name: 'missionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['game'] as _im5t12sm.GameEndpoint).completeMission(
                    session,
                    neighborId: params['neighborId'],
                    missionId: params['missionId'],
                    note: params['note'],
                  ),
        ),
        'joinNeighborhood': _is.MethodConnector(
          name: 'joinNeighborhood',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'street': _is.ParameterDescription(
              name: 'street',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['game'] as _im5t12sm.GameEndpoint)
                  .joinNeighborhood(
                    session,
                    displayName: params['displayName'],
                    street: params['street'],
                  ),
        ),
      },
    );
    connectors['issue'] = _is.EndpointConnector(
      name: 'issue',
      endpoint: endpoints['issue']!,
      methodConnectors: {
        'getCategories': _is.MethodConnector(
          name: 'getCategories',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['issue'] as _i2bx2j6j.IssueEndpoint)
                  .getCategories(session),
        ),
        'reverseGeocode': _is.MethodConnector(
          name: 'reverseGeocode',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['issue'] as _i2bx2j6j.IssueEndpoint)
                  .reverseGeocode(
                    session,
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                  ),
        ),
        'preparePhotoUpload': _is.MethodConnector(
          name: 'preparePhotoUpload',
          params: {
            'contentLength': _is.ParameterDescription(
              name: 'contentLength',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'mimeType': _is.ParameterDescription(
              name: 'mimeType',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['issue'] as _i2bx2j6j.IssueEndpoint)
                  .preparePhotoUpload(
                    session,
                    contentLength: params['contentLength'],
                    mimeType: params['mimeType'],
                  ),
        ),
        'createIssue': _is.MethodConnector(
          name: 'createIssue',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i3l9g7zf.CreateIssueRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['issue'] as _i2bx2j6j.IssueEndpoint).createIssue(
                    session,
                    params['request'],
                  ),
        ),
        'updateEnvironmentalIssueStatus': _is.MethodConnector(
          name: 'updateEnvironmentalIssueStatus',
          params: {
            'issueId': _is.ParameterDescription(
              name: 'issueId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetStatus': _is.ParameterDescription(
              name: 'targetStatus',
              type: _is.getType<_ijghz04q.EnvironmentalIssueStatus>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'evidenceUrl': _is.ParameterDescription(
              name: 'evidenceUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['issue'] as _i2bx2j6j.IssueEndpoint)
                  .updateEnvironmentalIssueStatus(
                    session,
                    issueId: params['issueId'],
                    targetStatus: params['targetStatus'],
                    notes: params['notes'],
                    evidenceUrl: params['evidenceUrl'],
                  ),
        ),
        'getMyIssues': _is.MethodConnector(
          name: 'getMyIssues',
          params: {
            'filterKey': _is.ParameterDescription(
              name: 'filterKey',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['issue'] as _i2bx2j6j.IssueEndpoint).getMyIssues(
                    session,
                    filterKey: params['filterKey'],
                  ),
        ),
        'getIssueById': _is.MethodConnector(
          name: 'getIssueById',
          params: {
            'issueId': _is.ParameterDescription(
              name: 'issueId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['issue'] as _i2bx2j6j.IssueEndpoint).getIssueById(
                    session,
                    issueId: params['issueId'],
                  ),
        ),
        'getIssueByComplaintId': _is.MethodConnector(
          name: 'getIssueByComplaintId',
          params: {
            'complaintId': _is.ParameterDescription(
              name: 'complaintId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['issue'] as _i2bx2j6j.IssueEndpoint)
                  .getIssueByComplaintId(
                    session,
                    complaintId: params['complaintId'],
                  ),
        ),
        'getIssueHistory': _is.MethodConnector(
          name: 'getIssueHistory',
          params: {
            'issueId': _is.ParameterDescription(
              name: 'issueId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['issue'] as _i2bx2j6j.IssueEndpoint)
                  .getIssueHistory(
                    session,
                    issueId: params['issueId'],
                  ),
        ),
      },
    );
  }
}
