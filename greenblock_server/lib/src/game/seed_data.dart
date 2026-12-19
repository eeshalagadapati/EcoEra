import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Monthly neighbourhood sustainability point target.
const int kNeighborhoodGoalPoints = 1000;

/// Default resident selected when the app opens.
const String kDefaultNeighborHandle = 'maya-patel';

const List<String> kAvatarPaletteHex = [
  '#2E7D32',
  '#00796B',
  '#E65100',
  '#4527A0',
  '#0277BD',
  '#558B2F',
  '#AD1457',
  '#00838F',
];

class _SeedMission {
  const _SeedMission({
    required this.slug,
    required this.title,
    required this.description,
    required this.category,
    required this.points,
    required this.iconKey,
    required this.co2SavedKg,
  });

  final String slug;
  final String title;
  final String description;
  final String category;
  final int points;
  final String iconKey;
  final double co2SavedKg;
}

class _SeedNeighbor {
  const _SeedNeighbor({
    required this.handle,
    required this.displayName,
    required this.street,
    required this.avatarColorHex,
    required this.completedSlugs,
  });

  final String handle;
  final String displayName;
  final String street;
  final String avatarColorHex;
  final List<String> completedSlugs;
}

const List<_SeedMission> _seedMissions = [
  _SeedMission(
    slug: 'reusable-bag-shop',
    title: 'Shop with reusable bags only',
    description:
        'Bring cloth or tote bags on your grocery run and skip single-use plastics.',
    category: 'Waste',
    points: 20,
    iconKey: 'bag',
    co2SavedKg: 0.4,
  ),
  _SeedMission(
    slug: 'five-minute-shower',
    title: 'Take a 5-minute eco shower',
    description:
        'Cut shower time to five minutes today to save hot water and heating energy.',
    category: 'Water',
    points: 25,
    iconKey: 'water',
    co2SavedKg: 0.7,
  ),
  _SeedMission(
    slug: 'unplug-phantom-loads',
    title: 'Unplug idle electronics overnight',
    description:
        'Switch off power strips for chargers, consoles, and TVs before bedtime.',
    category: 'Energy',
    points: 25,
    iconKey: 'bolt',
    co2SavedKg: 0.9,
  ),
  _SeedMission(
    slug: 'air-dry-laundry',
    title: 'Air-dry one load of laundry',
    description:
        'Hang clothes on a rack or balcony line instead of running the dryer.',
    category: 'Energy',
    points: 30,
    iconKey: 'sunny',
    co2SavedKg: 1.5,
  ),
  _SeedMission(
    slug: 'bike-or-walk-errand',
    title: 'Walk or bike instead of driving',
    description:
        'Replace one short neighbourhood car trip with walking, cycling, or transit.',
    category: 'Transport',
    points: 35,
    iconKey: 'bike',
    co2SavedKg: 2.4,
  ),
  _SeedMission(
    slug: 'compost-kitchen-scraps',
    title: 'Compost kitchen scraps today',
    description:
        'Separate fruit peels, coffee grounds, and veggie scraps for composting.',
    category: 'Waste',
    points: 40,
    iconKey: 'compost',
    co2SavedKg: 1.8,
  ),
  _SeedMission(
    slug: 'plant-pollinator-pot',
    title: 'Plant native pollinator herbs',
    description:
        'Add a bee-friendly herb or flower pot on your windowsill, porch, or yard.',
    category: 'Community',
    points: 50,
    iconKey: 'eco',
    co2SavedKg: 1.2,
  ),
  _SeedMission(
    slug: 'block-litter-sweep',
    title: 'Do a 15-minute block cleanup',
    description:
        'Grab gloves and pick up litter along your sidewalk or nearby pocket park.',
    category: 'Community',
    points: 60,
    iconKey: 'cleanup',
    co2SavedKg: 0.6,
  ),
];

const List<_SeedNeighbor> _seedNeighbors = [
  _SeedNeighbor(
    handle: 'leo-chen',
    displayName: 'Leo Chen',
    street: 'Oak Lane',
    avatarColorHex: '#00796B',
    completedSlugs: [
      'reusable-bag-shop',
      'five-minute-shower',
      'air-dry-laundry',
      'bike-or-walk-errand',
      'compost-kitchen-scraps',
    ],
  ),
  _SeedNeighbor(
    handle: 'priya-nair',
    displayName: 'Priya Nair',
    street: 'River Walk',
    avatarColorHex: '#E65100',
    completedSlugs: [
      'reusable-bag-shop',
      'unplug-phantom-loads',
      'plant-pollinator-pot',
      'compost-kitchen-scraps',
    ],
  ),
  _SeedNeighbor(
    handle: 'sam-rivera',
    displayName: 'Sam Rivera',
    street: 'Maple Ave',
    avatarColorHex: '#4527A0',
    completedSlugs: [
      'bike-or-walk-errand',
      'air-dry-laundry',
      'block-litter-sweep',
    ],
  ),
  _SeedNeighbor(
    handle: 'hannah-kim',
    displayName: 'Hannah Kim',
    street: 'Cedar Ct',
    avatarColorHex: '#0277BD',
    completedSlugs: [
      'five-minute-shower',
      'unplug-phantom-loads',
      'reusable-bag-shop',
    ],
  ),
  _SeedNeighbor(
    handle: 'maya-patel',
    displayName: 'Maya Patel',
    street: 'Maple Ave',
    avatarColorHex: '#2E7D32',
    completedSlugs: [
      'reusable-bag-shop',
      'unplug-phantom-loads',
    ],
  ),
];

/// Seeds missions, sample neighbours, and initial completions once when empty.
Future<void> ensureNeighborhoodSeeded(Session session) async {
  final existingMissionCount = await Mission.db.count(session);
  final existingNeighborCount = await Neighbor.db.count(session);
  if (existingMissionCount > 0 && existingNeighborCount > 0) {
    return;
  }

  await session.db.transaction((transaction) async {
    final missionCountTx = await Mission.db.count(
      session,
      transaction: transaction,
    );
    final neighborCountTx = await Neighbor.db.count(
      session,
      transaction: transaction,
    );
    if (missionCountTx > 0 && neighborCountTx > 0) {
      return;
    }

    final missionsBySlug = <String, Mission>{};
    if (missionCountTx == 0) {
      for (final seed in _seedMissions) {
        final inserted = await Mission.db.insertRow(
          session,
          Mission(
            slug: seed.slug,
            title: seed.title,
            description: seed.description,
            category: seed.category,
            points: seed.points,
            iconKey: seed.iconKey,
            co2SavedKg: seed.co2SavedKg,
            isActive: true,
          ),
          transaction: transaction,
        );
        missionsBySlug[inserted.slug] = inserted;
      }
    } else {
      final allMissions = await Mission.db.find(
        session,
        transaction: transaction,
      );
      for (final mission in allMissions) {
        missionsBySlug[mission.slug] = mission;
      }
    }

    if (neighborCountTx == 0) {
      final baseTime = DateTime.now().toUtc();
      var completionOffsetHours = 2;

      for (var i = 0; i < _seedNeighbors.length; i++) {
        final seed = _seedNeighbors[i];
        var totalPoints = 0;
        var completedCount = 0;

        for (final slug in seed.completedSlugs) {
          final mission = missionsBySlug[slug];
          if (mission != null) {
            totalPoints += mission.points;
            completedCount += 1;
          }
        }

        final neighbor = await Neighbor.db.insertRow(
          session,
          Neighbor(
            handle: seed.handle,
            displayName: seed.displayName,
            street: seed.street,
            totalPoints: totalPoints,
            missionsCompleted: completedCount,
            avatarColorHex: seed.avatarColorHex,
            joinedAt: baseTime.subtract(Duration(days: 14 - i)),
          ),
          transaction: transaction,
        );

        for (final slug in seed.completedSlugs) {
          final mission = missionsBySlug[slug];
          if (mission == null || mission.id == null || neighbor.id == null) {
            continue;
          }
          await MissionCompletion.db.insertRow(
            session,
            MissionCompletion(
              missionId: mission.id!,
              neighborId: neighbor.id!,
              pointsAwarded: mission.points,
              co2SavedKg: mission.co2SavedKg,
              note: null,
              completedAt: baseTime.subtract(
                Duration(hours: completionOffsetHours),
              ),
            ),
            transaction: transaction,
          );
          completionOffsetHours += 3;
        }
      }
    }
  });
}
