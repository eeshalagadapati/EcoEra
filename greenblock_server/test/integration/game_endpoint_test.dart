import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Game endpoint', (sessionBuilder, endpoints) {
    test(
      'when fetching initial snapshot then missions and leaderboard are seeded',
      () async {
        final snapshot = await endpoints.game.getSnapshot(sessionBuilder);

        expect(snapshot.missions.length, 8);
        expect(snapshot.leaderboard.length, 5);
        expect(snapshot.goalPoints, 1000);
        expect(snapshot.totalPoints, greaterThan(0));
        expect(snapshot.totalMissionsCompleted, greaterThan(0));
        expect(snapshot.totalCo2SavedKg, greaterThan(0));
        expect(snapshot.recentActivity, isNotEmpty);

        // Leaderboard is sorted in descending order by total points.
        for (var i = 1; i < snapshot.leaderboard.length; i++) {
          expect(
            snapshot.leaderboard[i - 1].totalPoints,
            greaterThanOrEqualTo(snapshot.leaderboard[i].totalPoints),
          );
        }
      },
    );

    test(
      'when completing an open mission then backend awards and saves points',
      () async {
        final before = await endpoints.game.getSnapshot(sessionBuilder);
        final openMission = before.missions.firstWhere((m) => !m.isCompleted);

        final result = await endpoints.game.completeMission(
          sessionBuilder,
          neighborId: before.activeNeighbor.id!,
          missionId: openMission.mission.id!,
          note: 'Completed this afternoon!',
        );

        expect(result.alreadyCompleted, isFalse);
        expect(result.pointsAwarded, openMission.mission.points);
        expect(
          result.updatedNeighbor.totalPoints,
          before.activeNeighbor.totalPoints + openMission.mission.points,
        );
        expect(
          result.updatedNeighbor.missionsCompleted,
          before.activeNeighbor.missionsCompleted + 1,
        );
        expect(
          result.snapshot.totalPoints,
          before.totalPoints + openMission.mission.points,
        );
        expect(
          result.snapshot.totalMissionsCompleted,
          before.totalMissionsCompleted + 1,
        );

        // Repeating the same completion does not double-award points.
        final duplicate = await endpoints.game.completeMission(
          sessionBuilder,
          neighborId: before.activeNeighbor.id!,
          missionId: openMission.mission.id!,
        );
        expect(duplicate.alreadyCompleted, isTrue);
        expect(duplicate.pointsAwarded, 0);
        expect(
          duplicate.updatedNeighbor.totalPoints,
          result.updatedNeighbor.totalPoints,
        );
      },
    );

    test(
      'when joining neighbourhood then new resident starts at zero points',
      () async {
        final created = await endpoints.game.joinNeighborhood(
          sessionBuilder,
          displayName: 'Alex Green',
          street: 'Birch Way',
        );

        expect(created.id, isNotNull);
        expect(created.displayName, 'Alex Green');
        expect(created.street, 'Birch Way');
        expect(created.totalPoints, 0);
        expect(created.missionsCompleted, 0);

        final snapshot = await endpoints.game.getSnapshot(
          sessionBuilder,
          neighborId: created.id,
        );
        expect(snapshot.activeNeighbor.id, created.id);
        expect(snapshot.missions.every((m) => !m.isCompleted), isTrue);
        expect(
          snapshot.leaderboard.any((n) => n.id == created.id),
          isTrue,
        );
      },
    );

    test('when joining with blank name then throws ArgumentError', () async {
      await expectLater(
        () => endpoints.game.joinNeighborhood(
          sessionBuilder,
          displayName: '   ',
          street: 'Maple Ave',
        ),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}
