import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'seed_data.dart';

/// Backend endpoint for the Greenblock neighbourhood sustainability game.
class GameEndpoint extends Endpoint {
  /// Returns missions, active player state, leaderboard, totals, and activity.
  Future<NeighborhoodSnapshot> getSnapshot(
    Session session, {
    int? neighborId,
  }) async {
    await ensureNeighborhoodSeeded(session);
    return _buildSnapshot(session, neighborId: neighborId);
  }

  /// Marks a mission complete for a neighbour and awards authoritative points.
  Future<CompleteMissionResult> completeMission(
    Session session, {
    required int neighborId,
    required int missionId,
    String? note,
  }) async {
    await ensureNeighborhoodSeeded(session);

    final trimmedNote = note?.trim();
    final sanitizedNote = (trimmedNote == null || trimmedNote.isEmpty)
        ? null
        : trimmedNote;
    if (sanitizedNote != null && sanitizedNote.length > 160) {
      throw ArgumentError('Reflection note must be 160 characters or fewer.');
    }

    late bool alreadyCompleted;
    late int pointsAwarded;
    late Neighbor updatedNeighbor;

    await session.db.transaction((transaction) async {
      final neighbor = await Neighbor.db.findById(
        session,
        neighborId,
        transaction: transaction,
      );
      if (neighbor == null) {
        throw ArgumentError('Neighbour with id $neighborId was not found.');
      }

      final mission = await Mission.db.findById(
        session,
        missionId,
        transaction: transaction,
      );
      if (mission == null || !mission.isActive) {
        throw ArgumentError('Mission with id $missionId is not available.');
      }

      final existing = await MissionCompletion.db.findFirstRow(
        session,
        where: (t) =>
            t.neighborId.equals(neighborId) & t.missionId.equals(missionId),
        transaction: transaction,
      );

      if (existing != null) {
        alreadyCompleted = true;
        pointsAwarded = 0;
        updatedNeighbor = neighbor;
        return;
      }

      await MissionCompletion.db.insertRow(
        session,
        MissionCompletion(
          missionId: missionId,
          neighborId: neighborId,
          pointsAwarded: mission.points,
          co2SavedKg: mission.co2SavedKg,
          note: sanitizedNote,
          completedAt: DateTime.now().toUtc(),
        ),
        transaction: transaction,
      );

      updatedNeighbor = await Neighbor.db.updateRow(
        session,
        neighbor.copyWith(
          totalPoints: neighbor.totalPoints + mission.points,
          missionsCompleted: neighbor.missionsCompleted + 1,
        ),
        transaction: transaction,
      );
      alreadyCompleted = false;
      pointsAwarded = mission.points;
    });

    final snapshot = await _buildSnapshot(session, neighborId: neighborId);
    return CompleteMissionResult(
      alreadyCompleted: alreadyCompleted,
      pointsAwarded: pointsAwarded,
      updatedNeighbor: updatedNeighbor,
      snapshot: snapshot,
    );
  }

  /// Creates a new neighbour profile on the board so a player can join by name.
  Future<Neighbor> joinNeighborhood(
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

    final baseHandle = _slugify(cleanedName);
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
    final colorHex =
        kAvatarPaletteHex[existingCount % kAvatarPaletteHex.length];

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

  Future<NeighborhoodSnapshot> _buildSnapshot(
    Session session, {
    int? neighborId,
  }) async {
    final missions = await Mission.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.points,
    );
    final neighbors = await Neighbor.db.find(session);
    final completions = await MissionCompletion.db.find(
      session,
      orderBy: (t) => t.completedAt.desc(),
    );

    if (neighbors.isEmpty) {
      throw StateError('Neighbourhood database has no neighbours seeded.');
    }

    final activeNeighbor = _resolveActiveNeighbor(neighbors, neighborId);
    final neighborsById = <int, Neighbor>{
      for (final n in neighbors)
        if (n.id != null) n.id!: n,
    };
    final missionsById = <int, Mission>{
      for (final m in missions)
        if (m.id != null) m.id!: m,
    };

    final totalCompletionsByMission = <int, int>{};
    final activeCompletionsByMission = <int, DateTime>{};
    var totalPoints = 0;
    var totalCo2SavedKg = 0.0;

    for (final c in completions) {
      totalPoints += c.pointsAwarded;
      totalCo2SavedKg += c.co2SavedKg;
      totalCompletionsByMission[c.missionId] =
          (totalCompletionsByMission[c.missionId] ?? 0) + 1;
      if (c.neighborId == activeNeighbor.id) {
        activeCompletionsByMission[c.missionId] = c.completedAt;
      }
    }

    final missionStatuses = missions.map((mission) {
      final completedAt = mission.id == null
          ? null
          : activeCompletionsByMission[mission.id!];
      final count = mission.id == null
          ? 0
          : (totalCompletionsByMission[mission.id!] ?? 0);
      return MissionStatus(
        mission: mission,
        isCompleted: completedAt != null,
        completedAt: completedAt,
        completionCount: count,
      );
    }).toList();

    final leaderboard = List<Neighbor>.from(neighbors)
      ..sort((a, b) {
        final byPoints = b.totalPoints.compareTo(a.totalPoints);
        if (byPoints != 0) return byPoints;
        final byCount = b.missionsCompleted.compareTo(a.missionsCompleted);
        if (byCount != 0) return byCount;
        return a.displayName.toLowerCase().compareTo(
          b.displayName.toLowerCase(),
        );
      });

    final recentActivity = <ActivityEntry>[];
    for (final c in completions) {
      final neighbor = neighborsById[c.neighborId];
      final mission = missionsById[c.missionId];
      if (neighbor == null || mission == null) continue;
      recentActivity.add(
        ActivityEntry(
          neighborName: neighbor.displayName,
          missionTitle: mission.title,
          pointsAwarded: c.pointsAwarded,
          completedAt: c.completedAt,
          avatarColorHex: neighbor.avatarColorHex,
        ),
      );
      if (recentActivity.length >= 8) break;
    }

    return NeighborhoodSnapshot(
      activeNeighbor: activeNeighbor,
      missions: missionStatuses,
      leaderboard: leaderboard,
      totalPoints: totalPoints,
      goalPoints: kNeighborhoodGoalPoints,
      totalMissionsCompleted: completions.length,
      totalCo2SavedKg: double.parse(totalCo2SavedKg.toStringAsFixed(1)),
      recentActivity: recentActivity,
    );
  }

  Neighbor _resolveActiveNeighbor(List<Neighbor> neighbors, int? neighborId) {
    if (neighborId != null) {
      for (final n in neighbors) {
        if (n.id == neighborId) return n;
      }
    }
    for (final n in neighbors) {
      if (n.handle == kDefaultNeighborHandle) return n;
    }
    return neighbors.first;
  }

  String _slugify(String input) {
    final normalized = input
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    return normalized.isEmpty ? 'neighbor' : normalized;
  }
}
