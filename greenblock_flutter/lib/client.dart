import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:greenblock_client/greenblock_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'services/resident_auth_service.dart';

// When you are running the app on a physical device, you need to set the
// server URL to the IP address of your computer. You can find the IP
// address by running `ipconfig` on Windows or `ifconfig` on Mac/Linux.
//
// You can set the variable when running or building your app like this:
// E.g. `flutter run --dart-define=SERVER_URL=https://api.example.com/`.
//
// Otherwise, the server URL is fetched from the assets/config.json file or
// defaults to http://$localhost:8080/ if not found.
final serverUrl = getServerUrl();

/// Shared Serverpod authentication key manager for EcoEra resident sessions.
final GreenblockAuthKeyManager authKeyManager = GreenblockAuthKeyManager();

/// Active server base URL once [initializeClient] has completed; null in tests.
String? activeClientHost;

/// Resolves [rawUrl] for the current runtime platform.
///
/// Rewrites `localhost`/`127.0.0.1` to `10.0.2.2` on Android when no explicit
/// `--dart-define=SERVER_URL` override was supplied so Android emulators reach
/// the host machine's Serverpod instance automatically.
String resolvePlatformServerUrl(
  String rawUrl, {
  required bool isWeb,
  required TargetPlatform platform,
  bool hasExplicitEnvOverride = false,
}) {
  if (hasExplicitEnvOverride) return rawUrl;
  if (!isWeb && platform == TargetPlatform.android) {
    final parsed = Uri.tryParse(rawUrl);
    if (parsed != null &&
        (parsed.host == 'localhost' || parsed.host == '127.0.0.1')) {
      return parsed.replace(host: '10.0.2.2').toString();
    }
  }
  return rawUrl;
}

/// Sets up a global client object that can be used to talk to the server from
/// anywhere in our app. The client is generated from your server code
/// and is set up to connect to a Serverpod running on a local server on
/// the default port. You will need to modify this to connect to staging or
/// production servers.
/// In a larger app, you may want to use the dependency injection of your choice
/// instead of using a global client object. This is just a simple example.
late final Client client;

Future<void> initializeClient() async {
  const envUrl = String.fromEnvironment('SERVER_URL');
  final resolvedUrl = resolvePlatformServerUrl(
    await serverUrl,
    isWeb: kIsWeb,
    platform: defaultTargetPlatform,
    hasExplicitEnvOverride: envUrl.isNotEmpty,
  );
  client = Client(resolvedUrl)
    ..authKeyProvider = authKeyManager
    ..connectivityMonitor = FlutterConnectivityMonitor();
  activeClientHost = client.host;
}
