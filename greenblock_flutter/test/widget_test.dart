// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenblock/screens/main_shell.dart';
import 'package:greenblock/theme/greenblock_theme.dart';
import 'package:greenblock/widgets/greenblock_bottom_nav_bar.dart';
import 'package:greenblock/widgets/leaderboard_view.dart';
import 'package:greenblock/widgets/mission_card.dart';
import 'package:greenblock/widgets/progress_hero_card.dart';
import 'package:greenblock_client/greenblock_client.dart';

void main() {
  testWidgets('ProgressHeroCard displays block progress and impact metrics', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: GreenblockTheme.light(),
        home: const Scaffold(
          body: ProgressHeroCard(
            totalPoints: 500,
            goalPoints: 1000,
            totalMissionsCompleted: 14,
            totalCo2SavedKg: 18.5,
            activePlayerName: 'Maya Patel',
            activePlayerPoints: 45,
            activePlayerCompleted: 2,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('50% reached'), findsOneWidget);
    expect(find.text('14'), findsOneWidget);
    expect(find.text('18.5 kg'), findsOneWidget);
    expect(find.text('45 pts · 2 done'), findsOneWidget);
  });

  testWidgets('MissionCard triggers completion callback when open', (
    tester,
  ) async {
    var tapped = false;
    final mission = Mission(
      id: 1,
      slug: 'bike-errand',
      title: 'Walk or bike instead of driving',
      description: 'Replace one short car trip.',
      category: 'Transport',
      points: 35,
      iconKey: 'bike',
      co2SavedKg: 2.4,
      isActive: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: GreenblockTheme.light(),
        home: Scaffold(
          body: MissionCard(
            status: MissionStatus(
              mission: mission,
              isCompleted: false,
              completionCount: 2,
            ),
            isBusy: false,
            onComplete: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('+35 pts'), findsOneWidget);
    await tester.tap(find.text('Mark complete'));
    expect(tapped, isTrue);
  });

  testWidgets('LeaderboardView highlights active neighbour and activity', (
    tester,
  ) async {
    final neighbors = [
      Neighbor(
        id: 1,
        handle: 'leo',
        displayName: 'Leo Chen',
        street: 'Oak Lane',
        totalPoints: 155,
        missionsCompleted: 5,
        avatarColorHex: '#00796B',
        joinedAt: DateTime.now().toUtc(),
      ),
      Neighbor(
        id: 2,
        handle: 'maya',
        displayName: 'Maya Patel',
        street: 'Maple Ave',
        totalPoints: 45,
        missionsCompleted: 2,
        avatarColorHex: '#2E7D32',
        joinedAt: DateTime.now().toUtc(),
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        theme: GreenblockTheme.light(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: LeaderboardView(
              leaderboard: neighbors,
              activeNeighborId: 2,
              recentActivity: [
                ActivityEntry(
                  neighborName: 'Leo Chen',
                  missionTitle: 'Compost kitchen scraps',
                  pointsAwarded: 40,
                  completedAt: DateTime.now().toUtc(),
                  avatarColorHex: '#00796B',
                ),
              ],
              onSelectNeighbor: (_) {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('Leo Chen'), findsOneWidget);
    expect(find.text('Maya Patel'), findsOneWidget);
    expect(find.text('YOU'), findsOneWidget);
    expect(find.text('+40'), findsOneWidget);
  });

  testWidgets('MainShell renders five ordered tabs and switches screens', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: GreenblockTheme.light(),
        home: const MainShell(
          homeScreen: Scaffold(body: Center(child: Text('Home Content'))),
          reportScreen: Scaffold(body: Center(child: Text('Report'))),
        ),
      ),
    );

    const expectedLabels = ['Home', 'Map', 'Report', 'Events', 'Profile'];
    double? previousX;
    for (final label in expectedLabels) {
      final finder = find.descendant(
        of: find.byType(GreenblockBottomNavBar),
        matching: find.text(label),
      );
      expect(finder, findsOneWidget);
      final currentX = tester.getCenter(finder).dx;
      if (previousX != null) {
        expect(currentX, greaterThan(previousX));
      }
      previousX = currentX;
    }

    // Starts on Home.
    expect(find.text('Home Content'), findsOneWidget);

    // Switches cleanly through Map, Report, Events, and Profile.
    for (final label in ['Map', 'Report', 'Events', 'Profile']) {
      await tester.tap(
        find.descendant(
          of: find.byType(GreenblockBottomNavBar),
          matching: find.text(label),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(IndexedStack),
          matching: find.text(label),
        ),
        findsWidgets,
      );
    }

    // Returns to Home.
    await tester.tap(
      find.descendant(
        of: find.byType(GreenblockBottomNavBar),
        matching: find.text('Home'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Home Content'), findsOneWidget);
  });

  testWidgets('GreenblockBottomNavBar handles narrow phones and safe areas', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: GreenblockTheme.dark(),
        home: const MediaQuery(
          data: MediaQueryData(
            size: Size(320, 640),
            padding: EdgeInsets.only(bottom: 34),
          ),
          child: MainShell(
            homeScreen: Scaffold(body: Center(child: Text('Home'))),
            reportScreen: Scaffold(body: Center(child: Text('Report'))),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    final barHeight = tester
        .getSize(find.byType(GreenblockBottomNavBar))
        .height;
    expect(barHeight, greaterThanOrEqualTo(122));
  });
}
