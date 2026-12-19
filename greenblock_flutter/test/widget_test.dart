// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenblock/games/sort_it_right/sort_it_right_screen.dart';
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

  testWidgets('MainShell renders six ordered tabs and switches screens', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: GreenblockTheme.light(),
        home: const MainShell(
          homeScreen: Scaffold(body: Center(child: Text('Home Content'))),
          gamesScreen: Scaffold(body: Center(child: Text('Games'))),
        ),
      ),
    );

    const expectedLabels = [
      'Home',
      'Map',
      'Games',
      'Report',
      'Events',
      'Profile',
    ];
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

    // Switches cleanly through Map, Games, Report, Events, and Profile.
    for (final label in ['Map', 'Games', 'Report', 'Events', 'Profile']) {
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

  testWidgets('SortItRightScreen plays a round, gives feedback, and replays', (
    tester,
  ) async {
    final items = [
      WasteSortItem(
        itemKey: 'plastic-bottle',
        name: 'Plastic Water Bottle',
        iconKey: 'bottle',
        correctBin: WasteBinType.recyclable,
        explanation: 'Clean plastic bottles belong in recycling.',
      ),
      WasteSortItem(
        itemKey: 'banana-peel',
        name: 'Banana Peel',
        iconKey: 'fruit',
        correctBin: WasteBinType.organic,
        explanation: 'Fruit peels break down naturally in compost.',
      ),
    ];

    var submittedCount = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: GreenblockTheme.light(),
        home: SortItRightScreen(
          loadItems: () async => items,
          loadRecentSessions: () async => const [],
          submitSession: (request) async {
            submittedCount += 1;
            return WasteSortSessionResult(
              session: WasteSortSession(
                id: 1,
                playerIdentifier: 'tester',
                gameKey: 'sort_it_right',
                participationType: 'educational_game',
                score: 10,
                correctCount: 1,
                totalQuestions: 2,
                completedAt: DateTime.now().toUtc(),
              ),
              feedback: const [],
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Plastic Water Bottle'), findsOneWidget);
    await tester.tap(find.text('Recyclable'));
    await tester.pumpAndSettle();
    expect(find.text('Nice sorting! +10 pts'), findsOneWidget);
    expect(
      find.text('Clean plastic bottles belong in recycling.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Next item'));
    await tester.pumpAndSettle();
    expect(find.text('Banana Peel'), findsOneWidget);

    // Wrong choice is handled kindly without deducting points.
    await tester.tap(find.text('General waste'));
    await tester.pumpAndSettle();
    expect(find.text('Good try! Belongs in Organic'), findsOneWidget);
    expect(find.text('10 pts'), findsWidgets);

    await tester.tap(find.text('See results'));
    await tester.pumpAndSettle();
    expect(submittedCount, 1);
    expect(find.text('Round complete!'), findsOneWidget);
    expect(find.text('Session saved to EcoEra'), findsOneWidget);
    expect(
      find.textContaining('Educational game participation only'),
      findsOneWidget,
    );

    await tester.tap(find.text('Play again'));
    await tester.pumpAndSettle();
    expect(find.text('Plastic Water Bottle'), findsOneWidget);
  });

  testWidgets('SortItRightScreen stays playable offline with Retry save', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: GreenblockTheme.light(),
        home: SortItRightScreen(
          loadItems: () async => [
            WasteSortItem(
              itemKey: 'plastic-bottle',
              name: 'Plastic Water Bottle',
              iconKey: 'bottle',
              correctBin: WasteBinType.recyclable,
              explanation: 'Clean plastic bottles belong in recycling.',
            ),
          ],
          loadRecentSessions: () async => throw Exception('offline'),
          submitSession: (_) async => throw Exception('offline'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Recyclable'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('See results'));
    await tester.pumpAndSettle();

    expect(find.text('Round complete!'), findsOneWidget);
    expect(find.text('Retry save'), findsOneWidget);
    expect(
      find.textContaining('Could not reach the EcoEra server'),
      findsOneWidget,
    );
  });

  testWidgets('MainShell uses sidebar with no bottom nav on desktop widths', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: GreenblockTheme.light(),
        home: const MainShell(
          homeScreen: Scaffold(body: Center(child: Text('Desktop Home'))),
          gamesScreen: Scaffold(body: Center(child: Text('Desktop Games'))),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(GreenblockBottomNavBar), findsNothing);
    expect(find.text('Greenblock'), findsOneWidget);
    expect(find.text('Desktop Home'), findsOneWidget);

    await tester.tap(find.text('Games'));
    await tester.pumpAndSettle();
    expect(find.text('Desktop Games'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Desktop Home'), findsOneWidget);
  });
}
