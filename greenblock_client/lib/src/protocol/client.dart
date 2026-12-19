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
import 'package:greenblock_client/src/protocol/game/complete_mission_result.dart'
    as _ih43fu2i;
import 'package:greenblock_client/src/protocol/game/neighbor.dart' as _iv0k2hca;
import 'package:greenblock_client/src/protocol/game/neighborhood_snapshot.dart'
    as _i4ugne65;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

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

  late final EndpointGame game = EndpointGame(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {'game': game};

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
