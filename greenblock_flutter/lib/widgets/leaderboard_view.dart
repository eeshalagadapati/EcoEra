// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../theme/greenblock_theme.dart';
import '../utils/mission_style.dart';

/// Displays the neighbourhood leaderboard and recent activity feed.
class LeaderboardView extends StatelessWidget {
  const LeaderboardView({
    super.key,
    required this.leaderboard,
    required this.activeNeighborId,
    required this.recentActivity,
    required this.onSelectNeighbor,
  });

  final List<Neighbor> leaderboard;
  final int? activeNeighborId;
  final List<ActivityEntry> recentActivity;
  final ValueChanged<Neighbor> onSelectNeighbor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final boardSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Neighbourhood leaderboard',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Tap any neighbour to view or play as their profile.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var i = 0; i < leaderboard.length; i++) ...[
                _LeaderboardRow(
                  rank: i + 1,
                  neighbor: leaderboard[i],
                  isActive: leaderboard[i].id == activeNeighborId,
                  onTap: () => onSelectNeighbor(leaderboard[i]),
                ),
                if (i < leaderboard.length - 1)
                  Divider(
                    height: 1,
                    indent: 66,
                    color: GreenblockTheme.borderLight,
                  ),
              ],
            ],
          ),
        ),
      ],
    );

    final activitySection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent block activity',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Latest verified completions across the neighbourhood.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        if (recentActivity.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'No missions completed yet. Be the first on your block!',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          )
        else
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var i = 0; i < recentActivity.length; i++) ...[
                  _ActivityRow(entry: recentActivity[i]),
                  if (i < recentActivity.length - 1)
                    const Divider(
                      height: 1,
                      indent: 62,
                      color: GreenblockTheme.borderLight,
                    ),
                ],
              ],
            ),
          ),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 820) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 6, child: boardSection),
              const SizedBox(width: 16),
              Expanded(flex: 5, child: activitySection),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            boardSection,
            const SizedBox(height: 22),
            activitySection,
          ],
        );
      },
    );
  }
}

class _LeaderboardRow extends StatelessWidget {
  const _LeaderboardRow({
    required this.rank,
    required this.neighbor,
    required this.isActive,
    required this.onTap,
  });

  final int rank;
  final Neighbor neighbor;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final avatarColor = colorFromHex(neighbor.avatarColorHex);

    return Material(
      color: isActive
          ? GreenblockTheme.limeAccent.withValues(alpha: 0.25)
          : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          child: Row(
            children: [
              SizedBox(
                width: 28,
                child: _RankBadge(rank: rank),
              ),
              const SizedBox(width: 10),
              CircleAvatar(
                radius: 20,
                backgroundColor: avatarColor,
                child: Text(
                  initialsFor(neighbor.displayName),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            neighbor.displayName,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isActive) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: const BoxDecoration(
                              color: GreenblockTheme.charcoal,
                              borderRadius: GreenblockTheme.pillRadius,
                            ),
                            child: const Text(
                              'YOU',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                color: GreenblockTheme.limeAccent,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${neighbor.street} · ${neighbor.missionsCompleted} ${neighbor.missionsCompleted == 1 ? 'mission' : 'missions'}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${neighbor.totalPoints}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: GreenblockTheme.charcoal,
                    ),
                  ),
                  Text(
                    'pts',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RankBadge extends StatelessWidget {
  const _RankBadge({required this.rank});

  final int rank;

  @override
  Widget build(BuildContext context) {
    final color = switch (rank) {
      1 => const Color(0xFFD9822B),
      2 => const Color(0xFF78909C),
      3 => const Color(0xFF8D6E63),
      _ => Theme.of(context).colorScheme.onSurfaceVariant,
    };

    if (rank <= 3) {
      return Icon(Icons.emoji_events_rounded, color: color, size: 22);
    }
    return Text(
      '$rank',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontWeight: FontWeight.w700,
        color: color,
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.entry});

  final ActivityEntry entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: colorFromHex(entry.avatarColorHex),
            child: Text(
              initialsFor(entry.neighborName),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: GreenblockTheme.charcoal,
                    ),
                    children: [
                      TextSpan(
                        text: entry.neighborName,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const TextSpan(text: ' completed '),
                      TextSpan(
                        text: entry.missionTitle,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  formatRelativeTime(entry.completedAt),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: const BoxDecoration(
              color: GreenblockTheme.limeAccent,
              borderRadius: GreenblockTheme.pillRadius,
            ),
            child: Text(
              '+${entry.pointsAwarded}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: GreenblockTheme.charcoal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
