import 'package:serverpod/serverpod.dart';

import '../game/neighbor_service.dart';
import '../game/seed_data.dart';
import '../generated/protocol.dart';
import 'auth_service.dart';

/// Authentication endpoint connecting resident profiles to Serverpod sessions.
class AuthEndpoint extends Endpoint {
  /// Authenticates as an existing neighbourhood resident profile and returns
  /// a bearer session token.
  Future<AuthSessionResult> signInAsResident(
    Session session, {
    int? neighborId,
    String? handle,
  }) async {
    await ensureNeighborhoodSeeded(session);

    Neighbor? neighbor;
    if (neighborId != null) {
      neighbor = await Neighbor.db.findById(session, neighborId);
    } else if (handle != null && handle.trim().isNotEmpty) {
      neighbor = await Neighbor.db.findFirstRow(
        session,
        where: (t) => t.handle.equals(handle.trim()),
      );
    } else {
      neighbor = await Neighbor.db.findFirstRow(
        session,
        where: (t) => t.handle.equals(kDefaultNeighborHandle),
      );
      neighbor ??= (await Neighbor.db.find(session, limit: 1)).firstOrNull;
    }

    if (neighbor == null || neighbor.id == null) {
      throw IssueException(
        code: 'PROFILE_NOT_FOUND',
        message: 'Resident profile was not found.',
      );
    }

    return _createSessionForNeighbor(session, neighbor);
  }

  /// Registers a new resident profile and issues an authenticated session.
  Future<AuthSessionResult> joinAndSignIn(
    Session session, {
    required String displayName,
    required String street,
  }) async {
    try {
      final neighbor = await createNeighborProfile(
        session,
        displayName: displayName,
        street: street,
      );
      return await _createSessionForNeighbor(session, neighbor);
    } on ArgumentError catch (e) {
      throw IssueException(
        code: 'INVALID_PROFILE',
        message: '${e.message}',
      );
    }
  }

  /// Returns the currently authenticated resident profile, or null if signed out.
  Future<Neighbor?> currentResident(Session session) async {
    final auth = session.authenticated;
    if (auth == null) return null;
    final neighborId = int.tryParse(auth.userIdentifier);
    if (neighborId == null) return null;
    return Neighbor.db.findById(session, neighborId);
  }

  /// Revokes the active session token on the server.
  Future<void> signOut(Session session) async {
    final authId = session.authenticated?.authId;
    final sessionId = authId == null ? null : int.tryParse(authId);
    if (sessionId != null) {
      await ResidentSession.db.deleteWhere(
        session,
        where: (t) => t.id.equals(sessionId),
      );
    }
  }

  Future<AuthSessionResult> _createSessionForNeighbor(
    Session session,
    Neighbor neighbor,
  ) async {
    final now = DateTime.now().toUtc();
    final expiresAt = now.add(const Duration(days: 30));
    final rawToken = generateSessionToken();

    await ResidentSession.db.insertRow(
      session,
      ResidentSession(
        tokenHash: hashSessionToken(rawToken),
        neighborId: neighbor.id!,
        role: 'resident',
        createdAt: now,
        expiresAt: expiresAt,
      ),
    );

    return AuthSessionResult(
      token: rawToken,
      neighbor: neighbor,
      role: 'resident',
      expiresAt: expiresAt,
    );
  }
}
