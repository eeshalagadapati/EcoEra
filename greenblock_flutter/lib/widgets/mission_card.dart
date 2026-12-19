// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../theme/greenblock_theme.dart';
import '../utils/mission_style.dart';

/// Card representing one sustainability mission with a completion action.
class MissionCard extends StatelessWidget {
  const MissionCard({
    super.key,
    required this.status,
    required this.isBusy,
    required this.onComplete,
  });

  final MissionStatus status;
  final bool isBusy;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) {
    final mission = status.mission;
    final theme = Theme.of(context);
    final accent = categoryAccentFor(mission.category);
    final isDone = status.isCompleted;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isDone
                        ? GreenblockTheme.limeAccent.withValues(alpha: 0.45)
                        : accent.withValues(alpha: 0.11),
                    borderRadius: GreenblockTheme.controlRadius,
                  ),
                  child: Icon(
                    isDone
                        ? Icons.check_rounded
                        : missionIconFor(mission.iconKey),
                    color: isDone ? GreenblockTheme.charcoal : accent,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.1),
                              borderRadius: GreenblockTheme.pillRadius,
                            ),
                            child: Text(
                              mission.category,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: accent,
                              ),
                            ),
                          ),
                          Text(
                            '${mission.co2SavedKg.toStringAsFixed(1)} kg CO₂',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        mission.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.2,
                          decoration: isDone
                              ? TextDecoration.lineThrough
                              : null,
                          color: isDone
                              ? theme.colorScheme.onSurfaceVariant
                              : GreenblockTheme.charcoal,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        mission.description,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: const BoxDecoration(
                    color: GreenblockTheme.limeAccent,
                    borderRadius: GreenblockTheme.pillRadius,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 15,
                        color: GreenblockTheme.charcoal,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '+${mission.points} pts',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: GreenblockTheme.charcoal,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    status.completionCount == 0
                        ? 'Be the first neighbour!'
                        : '${status.completionCount} ${status.completionCount == 1 ? 'neighbour' : 'neighbours'} did this',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                if (isDone)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: GreenblockTheme.canvas,
                      borderRadius: GreenblockTheme.pillRadius,
                      border: Border.all(color: GreenblockTheme.borderLight),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.verified_rounded,
                          size: 15,
                          color: GreenblockTheme.success,
                        ),
                        SizedBox(width: 5),
                        Text(
                          'Completed',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: GreenblockTheme.charcoal,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  FilledButton(
                    onPressed: isBusy ? null : onComplete,
                    child: isBusy
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Mark complete'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
