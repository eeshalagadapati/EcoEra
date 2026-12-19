import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:greenblock_client/greenblock_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../client.dart';

/// Persists and provides the Serverpod bearer token for authenticated calls.
class GreenblockAuthKeyManager implements ClientAuthKeyProvider {
  static const String _tokenPrefsKey = 'ecoera_session_token';
  String? _cachedToken;

  @override
  Future<String?> get authHeaderValue async {
    final token = await getToken();
    if (token == null || token.isEmpty) return null;
    return wrapAsBearerAuthHeaderValue(token);
  }

  /// Reads the active session token from memory or persistent storage.
  Future<String?> getToken() async {
    if (_cachedToken != null) return _cachedToken;
    final prefs = await SharedPreferences.getInstance();
    _cachedToken = prefs.getString(_tokenPrefsKey);
    return _cachedToken;
  }

  /// Saves a new bearer session token.
  Future<void> setToken(String token) async {
    _cachedToken = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenPrefsKey, token);
  }

  /// Clears any saved bearer token.
  Future<void> clearToken() async {
    _cachedToken = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenPrefsKey);
  }
}

/// Shared authenticated resident session controller synced across tabs.
class ResidentSessionController extends ChangeNotifier {
  ResidentSessionController._();

  static final ResidentSessionController instance =
      ResidentSessionController._();

  static const String _neighborIdPrefsKey = 'ecoera_active_neighbor_id';

  Neighbor? _activeResident;
  bool _isAuthenticating = false;
  String? _errorMessage;
  Future<Neighbor?>? _inFlightSignIn;

  Neighbor? get activeResident => _activeResident;
  bool get isAuthenticating => _isAuthenticating;
  String? get errorMessage => _errorMessage;
  bool get isSignedIn => _activeResident != null;

  /// Ensures the current client has a valid Serverpod session for the active
  /// resident, restoring an existing token or authenticating seamlessly.
  Future<Neighbor?> ensureAuthenticated({int? preferredNeighborId}) async {
    if (_activeResident != null &&
        (preferredNeighborId == null ||
            _activeResident!.id == preferredNeighborId)) {
      return _activeResident;
    }

    if (_inFlightSignIn != null && preferredNeighborId == null) {
      return _inFlightSignIn;
    }

    final future = _performSignIn(preferredNeighborId: preferredNeighborId);
    _inFlightSignIn = future;
    try {
      return await future;
    } finally {
      if (identical(_inFlightSignIn, future)) {
        _inFlightSignIn = null;
      }
    }
  }

  Future<Neighbor?> _performSignIn({int? preferredNeighborId}) async {
    _isAuthenticating = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final savedId = preferredNeighborId ?? prefs.getInt(_neighborIdPrefsKey);
      final existingToken = await authKeyManager.getToken();

      if (existingToken != null && existingToken.isNotEmpty) {
        final current = await client.auth.currentResident();
        final matchesPreferred = preferredNeighborId == null
            ? (savedId == null || current?.id == savedId)
            : current?.id == preferredNeighborId;
        if (current != null && matchesPreferred) {
          _activeResident = current;
          _isAuthenticating = false;
          notifyListeners();
          return current;
        }
      }

      final session = await client.auth.signInAsResident(neighborId: savedId);
      await authKeyManager.setToken(session.token);
      if (session.neighbor.id != null) {
        await prefs.setInt(_neighborIdPrefsKey, session.neighbor.id!);
      }
      _activeResident = session.neighbor;
      _isAuthenticating = false;
      notifyListeners();
      return session.neighbor;
    } catch (error) {
      _errorMessage = error.toString();
      _isAuthenticating = false;
      notifyListeners();
      return null;
    }
  }

  /// Switches the authenticated resident session to [neighbor].
  Future<Neighbor?> switchResident(Neighbor neighbor) async {
    if (neighbor.id == null) return null;
    return ensureAuthenticated(preferredNeighborId: neighbor.id);
  }

  /// Creates a new resident profile and authenticates as them.
  Future<Neighbor> joinAndAuthenticate({
    required String displayName,
    required String street,
  }) async {
    _isAuthenticating = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final session = await client.auth.joinAndSignIn(
        displayName: displayName,
        street: street,
      );
      await authKeyManager.setToken(session.token);
      final prefs = await SharedPreferences.getInstance();
      if (session.neighbor.id != null) {
        await prefs.setInt(_neighborIdPrefsKey, session.neighbor.id!);
      }
      _activeResident = session.neighbor;
      _isAuthenticating = false;
      notifyListeners();
      return session.neighbor;
    } catch (error) {
      _errorMessage = error.toString();
      _isAuthenticating = false;
      notifyListeners();
      rethrow;
    }
  }

  /// Signs out of the current Serverpod session.
  Future<void> signOut() async {
    try {
      await client.auth.signOut();
    } catch (_) {
      // Ignore network errors while clearing local session state.
    }
    await authKeyManager.clearToken();
    _activeResident = null;
    notifyListeners();
  }
}
