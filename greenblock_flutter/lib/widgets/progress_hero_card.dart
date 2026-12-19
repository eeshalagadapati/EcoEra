// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/greenblock_theme.dart';

/// Displays the neighbourhood block goal, impact metrics, and active resident
/// contribution in a responsive dashboard bento grid.
class ProgressHeroCard extends StatelessWidget {
  const ProgressHeroCard({
    super.key,
    required this.totalPoints,
    required this.goalPoints,
    required this.totalMissionsCompleted,
    required this.totalCo2SavedKg,
    required this.activePlayerName,
    required this.activePlayerPoints,
    required this.activePlayerCompleted,
  });

  final int totalPoints;
  final int goalPoints;
  final int totalMissionsCompleted;
  final double totalCo2SavedKg;
  final String activePlayerName;
  final int activePlayerPoints;
  final int activePlayerCompleted;

  @override
  Widget build(BuildContext context) {
    final safeGoal = goalPoints <= 0 ? 1 : goalPoints;
    final progress = (totalPoints / safeGoal).clamp(0.0, 1.0);
    final percent = (progress * 100).round();
    final remaining = (safeGoal - totalPoints).clamp(0, safeGoal);

    final goalCard = _BlockGoalCard(
      totalPoints: totalPoints,
      goalPoints: safeGoal,
      percent: percent,
      progress: progress,
      remaining: remaining,
    );

    final sideStats = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: _CompactStatCard(
                icon: Icons.check_circle_outline_rounded,
                label: 'Actions',
                value: '$totalMissionsCompleted',
                detail: 'Completed',
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _CompactStatCard(
                icon: Icons.cloud_outlined,
                label: 'CO₂ saved',
                value: '${totalCo2SavedKg.toStringAsFixed(1)} kg',
                detail: 'Estimated',
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _PersonalContributionCard(
          playerName: activePlayerName,
          points: activePlayerPoints,
          completed: activePlayerCompleted,
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 740) {
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 6, child: goalCard),
                const SizedBox(width: 14),
                Expanded(flex: 5, child: sideStats),
              ],
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            goalCard,
            const SizedBox(height: 14),
            sideStats,
          ],
        );
      },
    );
  }
}

class _BlockGoalCard extends StatelessWidget {
  const _BlockGoalCard({
    required this.totalPoints,
    required this.goalPoints,
    required this.percent,
    required this.progress,
    required this.remaining,
  });

  final int totalPoints;
  final int goalPoints;
  final int percent;
  final double progress;
  final int remaining;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: GreenblockTheme.cardSurface,
        borderRadius: GreenblockTheme.cardRadius,
        border: Border.all(color: GreenblockTheme.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: GreenblockTheme.canvas,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.park_outlined,
                  color: GreenblockTheme.charcoal,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Block Goal',
                style: TextStyle(
                  color: GreenblockTheme.charcoal,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: const BoxDecoration(
                  color: GreenblockTheme.limeAccent,
                  borderRadius: GreenblockTheme.pillRadius,
                ),
                child: Text(
                  '$percent% reached',
                  style: const TextStyle(
                    color: GreenblockTheme.charcoal,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '$totalPoints',
                  style: const TextStyle(
                    color: GreenblockTheme.charcoal,
                    fontSize: 40,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.0,
                    height: 1.0,
                  ),
                ),
                TextSpan(
                  text: ' / $goalPoints pts',
                  style: const TextStyle(
                    color: GreenblockTheme.textMuted,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            remaining == 0
                ? 'Goal achieved! Every extra mission boosts our green streak.'
                : '$remaining pts to unlock this month’s neighbourhood tree planting.',
            style: const TextStyle(
              color: GreenblockTheme.textMuted,
              fontSize: 13,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: GreenblockTheme.pillRadius,
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: progress),
              duration: const Duration(milliseconds: 550),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) {
                return LinearProgressIndicator(
                  value: value,
                  minHeight: 12,
                  backgroundColor: GreenblockTheme.canvas,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    GreenblockTheme.limeAccent,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 12,
              runSpacing: 4,
              children: [
                Text(
                  '$remaining pts remaining',
                  style: const TextStyle(
                    color: GreenblockTheme.charcoal,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Target: $goalPoints pts',
                  style: const TextStyle(
                    color: GreenblockTheme.textMuted,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactStatCard extends StatelessWidget {
  const _CompactStatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.detail,
  });

  final IconData icon;
  final String label;
  final String value;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: GreenblockTheme.cardSurface,
        borderRadius: GreenblockTheme.cardRadius,
        border: Border.all(color: GreenblockTheme.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: GreenblockTheme.canvas,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 16, color: GreenblockTheme.charcoal),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: GreenblockTheme.textMuted,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: const TextStyle(
              color: GreenblockTheme.charcoal,
              fontSize: 24,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            detail,
            style: const TextStyle(
              color: GreenblockTheme.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _PersonalContributionCard extends StatelessWidget {
  const _PersonalContributionCard({
    required this.playerName,
    required this.points,
    required this.completed,
  });

  final String playerName;
  final int points;
  final int completed;

  @override
  Widget build(BuildContext context) {
    final firstName = playerName.trim().split(' ').first;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        color: GreenblockTheme.charcoal,
        borderRadius: GreenblockTheme.cardRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.person_outline_rounded,
                color: Colors.white,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "$firstName's contribution",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                '$points pts · $completed done',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.68),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _ContrastMetric(
                  accent: GreenblockTheme.limeAccent,
                  value: '$points',
                  unit: 'pts',
                  label: 'Points earned',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _ContrastMetric(
                  accent: GreenblockTheme.lavenderAccent,
                  value: '$completed',
                  unit: 'done',
                  label: 'Missions logged',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContrastMetric extends StatelessWidget {
  const _ContrastMetric({
    required this.accent,
    required this.value,
    required this.unit,
    required this.label,
  });

  final Color accent;
  final String value;
  final String unit;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 4,
          height: 36,
          decoration: BoxDecoration(
            color: accent,
            borderRadius: GreenblockTheme.pillRadius,
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        height: 1.0,
                      ),
                    ),
                    TextSpan(
                      text: ' $unit',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.65),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
