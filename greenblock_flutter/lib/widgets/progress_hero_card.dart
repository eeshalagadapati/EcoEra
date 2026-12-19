// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/greenblock_theme.dart';

/// Displays total neighbourhood sustainability progress toward the block goal.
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

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [
            GreenblockTheme.forestDark,
            GreenblockTheme.forest,
            Color(0xFF2D8A5E),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: GreenblockTheme.forest.withValues(alpha: 0.22),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.park_outlined, color: Colors.white, size: 15),
                    SizedBox(width: 6),
                    Text(
                      'BLOCK GOAL',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.9,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                '$percent% reached',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '$totalPoints',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    height: 1.0,
                  ),
                ),
                TextSpan(
                  text: ' / $goalPoints pts',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            remaining == 0
                ? 'Goal achieved! Every extra mission boosts our green streak.'
                : '$remaining pts to unlock this month’s neighbourhood tree planting.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.88),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: progress),
              duration: const Duration(milliseconds: 550),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) {
                return LinearProgressIndicator(
                  value: value,
                  minHeight: 11,
                  backgroundColor: Colors.white.withValues(alpha: 0.2),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFFC5F4A6),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _MetricPill(
                icon: Icons.check_circle_outline,
                label: 'Actions',
                value: '$totalMissionsCompleted',
              ),
              _MetricPill(
                icon: Icons.cloud_outlined,
                label: 'CO₂ saved',
                value: '${totalCo2SavedKg.toStringAsFixed(1)} kg',
              ),
              _MetricPill(
                icon: Icons.person_outline,
                label: activePlayerName.split(' ').first,
                value: '$activePlayerPoints pts · $activePlayerCompleted done',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricPill extends StatelessWidget {
  const _MetricPill({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white.withValues(alpha: 0.92), size: 16),
          const SizedBox(width: 7),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.78),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
