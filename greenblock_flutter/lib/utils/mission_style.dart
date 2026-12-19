// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/greenblock_theme.dart';

/// Maps backend mission icon keys to Material icons.
IconData missionIconFor(String iconKey) {
  return switch (iconKey) {
    'bag' => Icons.shopping_bag_outlined,
    'water' => Icons.water_drop_outlined,
    'bolt' => Icons.bolt_outlined,
    'sunny' => Icons.wb_sunny_outlined,
    'bike' => Icons.pedal_bike_outlined,
    'compost' => Icons.recycling_outlined,
    'eco' => Icons.local_florist_outlined,
    'cleanup' => Icons.cleaning_services_outlined,
    _ => Icons.eco_outlined,
  };
}

/// Maps mission categories to soft accent colors.
Color categoryAccentFor(String category) {
  return switch (category) {
    'Waste' => GreenblockTheme.forest,
    'Water' => const Color(0xFF0277BD),
    'Energy' => GreenblockTheme.amber,
    'Transport' => const Color(0xFF00796B),
    'Community' => const Color(0xFF6A1B9A),
    _ => GreenblockTheme.forest,
  };
}

/// Parses a `#RRGGBB` hex string safely.
Color colorFromHex(String hex) {
  final cleaned = hex.replaceFirst('#', '').trim();
  if (cleaned.length == 6) {
    final value = int.tryParse('FF$cleaned', radix: 16);
    if (value != null) {
      return Color(value);
    }
  }
  return GreenblockTheme.forest;
}

/// Returns up to two uppercase initials for a display name.
String initialsFor(String name) {
  final parts = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((p) => p.isNotEmpty)
      .toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
}

/// Formats a UTC timestamp into a compact relative label.
String formatRelativeTime(DateTime timestamp) {
  final diff = DateTime.now().toUtc().difference(timestamp.toUtc());
  if (diff.inSeconds < 60) return 'just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  return '${diff.inDays}d ago';
}
