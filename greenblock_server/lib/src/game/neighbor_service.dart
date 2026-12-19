import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'seed_data.dart';

/// Shared helper to validate and insert a new [Neighbor] profile.
Future<Neighbor> createNeighborProfile(
  Session session, {
  required String displayName,
  required String street,
}) async {
  await ensureNeighborhoodSeeded(session);

  final cleanedName = displayName.trim();
  if (cleanedName.isEmpty) {
    throw ArgumentError('Please enter your name.');
  }
  if (cleanedName.length > 40) {
    throw ArgumentError('Name must be 40 characters or fewer.');
  }

  final cleanedStreet = street.trim().isEmpty ? 'Maple Ave' : street.trim();
  if (cleanedStreet.length > 40) {
    throw ArgumentError('Street name must be 40 characters or fewer.');
  }

  final baseHandle = _slugifyNeighborHandle(cleanedName);
  var handle = baseHandle;
  var suffix = 2;
  while (await Neighbor.db.findFirstRow(
        session,
        where: (t) => t.handle.equals(handle),
      ) !=
      null) {
    handle = '$baseHandle-$suffix';
    suffix += 1;
  }

  final existingCount = await Neighbor.db.count(session);
  final colorHex = kAvatarPaletteHex[existingCount % kAvatarPaletteHex.length];

  return Neighbor.db.insertRow(
    session,
    Neighbor(
      handle: handle,
      displayName: cleanedName,
      street: cleanedStreet,
      totalPoints: 0,
      missionsCompleted: 0,
      avatarColorHex: colorHex,
      joinedAt: DateTime.now().toUtc(),
    ),
  );
}

String _slugifyNeighborHandle(String input) {
  final normalized = input
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-+|-+$'), '');
  return normalized.isEmpty ? 'neighbor' : normalized;
}
