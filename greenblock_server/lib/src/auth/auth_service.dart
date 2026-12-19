import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Hashes a raw bearer token with SHA-256 for database storage and lookup.
String hashSessionToken(String rawToken) {
  return sha256.convert(utf8.encode(rawToken)).toString();
}

/// Generates a cryptographically secure random URL-safe bearer token.
String generateSessionToken() {
  final random = Random.secure();
  final bytes = List<int>.generate(32, (_) => random.nextInt(256));
  return base64UrlEncode(bytes).replaceAll('=', '');
}

/// Maps a stored session role string to Serverpod authorization scopes.
Set<Scope> scopesForSessionRole(String role) {
  return switch (role) {
    'reviewer' => {const Scope('reviewer')},
    'verifier' => {const Scope('reviewer'), const Scope('verifier')},
    _ => {const Scope('resident')},
  };
}

/// Serverpod [AuthenticationHandler] backed by the `resident_session` table.
Future<AuthenticationInfo?> residentAuthenticationHandler(
  Session session,
  String token,
) async {
  final cleaned = token.trim();
  if (cleaned.isEmpty) return null;

  final tokenHash = hashSessionToken(cleaned);
  final now = DateTime.now().toUtc();
  final record = await ResidentSession.db.findFirstRow(
    session,
    where: (t) => t.tokenHash.equals(tokenHash) & (t.expiresAt > now),
  );
  if (record == null) {
    return null;
  }

  return AuthenticationInfo(
    '${record.neighborId}',
    scopesForSessionRole(record.role),
    authId: '${record.id ?? tokenHash.substring(0, 12)}',
  );
}

/// Extracts the authenticated integer neighbor ID from [session], throwing
/// [IssueException] when missing or malformed.
int requireAuthenticatedResidentId(Session session) {
  final auth = session.authenticated;
  if (auth == null) {
    throw IssueException(
      code: 'UNAUTHENTICATED',
      message: 'Authentication is required to access EcoEra issue reporting.',
    );
  }
  final parsed = int.tryParse(auth.userIdentifier);
  if (parsed == null || parsed <= 0) {
    throw IssueException(
      code: 'INVALID_AUTH',
      message: 'Authenticated resident identity could not be verified.',
    );
  }
  return parsed;
}
