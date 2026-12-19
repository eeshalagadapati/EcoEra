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
import 'package:greenblock_server/src/generated/games/submit_waste_sort_request.dart'
    as _iq12cn4s;
import 'package:serverpod/serverpod.dart' as _is;
import '../game/game_endpoint.dart' as _im5t12sm;
import '../games/waste_sort_endpoint.dart' as _itj5w923;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'game': _im5t12sm.GameEndpoint()
        ..initialize(
          server,
          'game',
          null,
        ),
      'wasteSort': _itj5w923.WasteSortEndpoint()
        ..initialize(
          server,
          'wasteSort',
          null,
        ),
    };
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
    connectors['wasteSort'] = _is.EndpointConnector(
      name: 'wasteSort',
      endpoint: endpoints['wasteSort']!,
      methodConnectors: {
        'getItems': _is.MethodConnector(
          name: 'getItems',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['wasteSort'] as _itj5w923.WasteSortEndpoint)
                  .getItems(session),
        ),
        'submitSession': _is.MethodConnector(
          name: 'submitSession',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iq12cn4s.SubmitWasteSortRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['wasteSort'] as _itj5w923.WasteSortEndpoint)
                  .submitSession(
                    session,
                    params['request'],
                  ),
        ),
        'getRecentSessions': _is.MethodConnector(
          name: 'getRecentSessions',
          params: {
            'userProfileId': _is.ParameterDescription(
              name: 'userProfileId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'playerIdentifier': _is.ParameterDescription(
              name: 'playerIdentifier',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['wasteSort'] as _itj5w923.WasteSortEndpoint)
                  .getRecentSessions(
                    session,
                    userProfileId: params['userProfileId'],
                    playerIdentifier: params['playerIdentifier'],
                    limit: params['limit'],
                  ),
        ),
      },
    );
  }
}
