import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class _SeedNeighborhood {
  const _SeedNeighborhood({
    required this.slug,
    required this.name,
    required this.wardOrBlock,
    required this.city,
  });

  final String slug;
  final String name;
  final String wardOrBlock;
  final String city;
}

class _SeedBadge {
  const _SeedBadge({
    required this.badgeKey,
    required this.name,
    required this.description,
    required this.criteriaType,
    required this.criteriaThreshold,
    required this.criteriaMetadataJson,
    required this.iconKey,
  });

  final String badgeKey;
  final String name;
  final String description;
  final String criteriaType;
  final int criteriaThreshold;
  final String? criteriaMetadataJson;
  final String iconKey;
}

/// Static neighbourhood reference rows (no user data or fake activity).
const List<_SeedNeighborhood> _referenceNeighborhoods = [
  _SeedNeighborhood(
    slug: 'maple-ave',
    name: 'Maple Ave',
    wardOrBlock: 'Block A',
    city: 'Greenblock',
  ),
  _SeedNeighborhood(
    slug: 'oak-lane',
    name: 'Oak Lane',
    wardOrBlock: 'Block B',
    city: 'Greenblock',
  ),
  _SeedNeighborhood(
    slug: 'river-walk',
    name: 'River Walk',
    wardOrBlock: 'Block C',
    city: 'Greenblock',
  ),
  _SeedNeighborhood(
    slug: 'cedar-ct',
    name: 'Cedar Ct',
    wardOrBlock: 'Block D',
    city: 'Greenblock',
  ),
];

/// Static earnable badge definitions (no user awards).
const List<_SeedBadge> _referenceBadges = [
  _SeedBadge(
    badgeKey: 'first_verified_action',
    name: 'First Step',
    description: 'Complete and verify your first sustainability action.',
    criteriaType: 'verified_actions_count',
    criteriaThreshold: 1,
    criteriaMetadataJson: '{"scope":"user"}',
    iconKey: 'eco',
  ),
  _SeedBadge(
    badgeKey: 'streak_7_days',
    name: 'Week Warrior',
    description: 'Maintain a 7-day sustainability streak (UTC dates).',
    criteriaType: 'streak_days',
    criteriaThreshold: 7,
    criteriaMetadataJson: '{"actionType":"any"}',
    iconKey: 'streak',
  ),
  _SeedBadge(
    badgeKey: 'points_500',
    name: 'Green Catalyst',
    description: 'Earn 500 verified points in the ledger.',
    criteriaType: 'points_total',
    criteriaThreshold: 500,
    criteriaMetadataJson: '{"period":"all-time"}',
    iconKey: 'star',
  ),
  _SeedBadge(
    badgeKey: 'civic_resolver_3',
    name: 'Block Champion',
    description: 'Have 3 reported neighbourhood issues resolved.',
    criteriaType: 'issues_resolved',
    criteriaThreshold: 3,
    criteriaMetadataJson: '{"scope":"reporter"}',
    iconKey: 'shield',
  ),
];

/// Idempotently seeds ONLY static reference data: neighbourhoods and badge definitions.
/// Never seeds users, memberships, issue reports, actions, streaks, or points ledger rows.
Future<void> seedFoundationReferenceData(Session session) async {
  final now = DateTime.now().toUtc();

  await session.db.transaction((transaction) async {
    for (final seed in _referenceNeighborhoods) {
      final existing = await Neighborhood.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(seed.slug),
        transaction: transaction,
      );
      if (existing != null) continue;

      await Neighborhood.db.insertRow(
        session,
        Neighborhood(
          slug: seed.slug,
          name: seed.name,
          wardOrBlock: seed.wardOrBlock,
          city: seed.city,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    }

    for (final seed in _referenceBadges) {
      final existing = await BadgeDefinition.db.findFirstRow(
        session,
        where: (t) => t.badgeKey.equals(seed.badgeKey),
        transaction: transaction,
      );
      if (existing != null) continue;

      await BadgeDefinition.db.insertRow(
        session,
        BadgeDefinition(
          badgeKey: seed.badgeKey,
          name: seed.name,
          description: seed.description,
          criteriaType: seed.criteriaType,
          criteriaThreshold: seed.criteriaThreshold,
          criteriaMetadataJson: seed.criteriaMetadataJson,
          iconKey: seed.iconKey,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    }
  });
}
