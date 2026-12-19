// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../client.dart';

/// Display helpers for issue categories, priorities, statuses, and authorities.
abstract final class IssueStyle {
  /// Rewrites localhost storage URLs to match [activeClientHost] so photos
  /// render on Android emulators (`10.0.2.2`) and LAN devices too.
  static String resolveMediaUrl(String rawUrl, {String? serverHost}) {
    final parsed = Uri.tryParse(rawUrl);
    final baseHost = serverHost ?? activeClientHost;
    if (parsed == null || baseHost == null || baseHost.isEmpty) {
      return rawUrl;
    }
    final isLocalStorageHost =
        parsed.host == 'localhost' || parsed.host == '127.0.0.1';
    if (!isLocalStorageHost) return rawUrl;

    final base = Uri.tryParse(baseHost);
    if (base == null || base.host.isEmpty) return rawUrl;
    return parsed
        .replace(
          scheme: base.scheme.isNotEmpty ? base.scheme : parsed.scheme,
          host: base.host,
          port: base.hasPort ? base.port : parsed.port,
        )
        .toString();
  }

  static String categoryLabel(IssueCategory category) {
    return switch (category) {
      IssueCategory.overflowingGarbageBins => 'Overflowing Garbage Bins',
      IssueCategory.illegalGarbageDumping => 'Illegal Garbage Dumping',
      IssueCategory.missedGarbageCollection => 'Missed Garbage Collection',
      IssueCategory.roadsideLittering => 'Roadside Littering',
      IssueCategory.drainageAndWastewater => 'Drainage and Wastewater',
      IssueCategory.plasticWasteAccumulation => 'Plastic Waste Accumulation',
      IssueCategory.constructionWaste => 'Construction Waste',
      IssueCategory.publicSanitation => 'Public Sanitation',
      IssueCategory.otherEnvironmentalIssues => 'Other Environmental Issues',
    };
  }

  static IconData categoryIcon(IssueCategory category) {
    return switch (category) {
      IssueCategory.overflowingGarbageBins => Icons.delete_sweep_outlined,
      IssueCategory.illegalGarbageDumping => Icons.report_problem_outlined,
      IssueCategory.missedGarbageCollection => Icons.local_shipping_outlined,
      IssueCategory.roadsideLittering => Icons.cleaning_services_outlined,
      IssueCategory.drainageAndWastewater => Icons.water_damage_outlined,
      IssueCategory.plasticWasteAccumulation => Icons.recycling_outlined,
      IssueCategory.constructionWaste => Icons.construction_outlined,
      IssueCategory.publicSanitation => Icons.sanitizer_outlined,
      IssueCategory.otherEnvironmentalIssues => Icons.eco_outlined,
    };
  }

  static Color categoryColor(IssueCategory category) {
    return switch (category) {
      IssueCategory.overflowingGarbageBins => const Color(0xFF2E7D32),
      IssueCategory.illegalGarbageDumping => const Color(0xFFC62828),
      IssueCategory.missedGarbageCollection => const Color(0xFFEF6C00),
      IssueCategory.roadsideLittering => const Color(0xFF00796B),
      IssueCategory.drainageAndWastewater => const Color(0xFF0277BD),
      IssueCategory.plasticWasteAccumulation => const Color(0xFF558B2F),
      IssueCategory.constructionWaste => const Color(0xFF6D4C41),
      IssueCategory.publicSanitation => const Color(0xFFAD1457),
      IssueCategory.otherEnvironmentalIssues => const Color(0xFF1E6F4A),
    };
  }

  static String priorityLabel(IssuePriority priority) {
    return switch (priority) {
      IssuePriority.low => 'Low',
      IssuePriority.medium => 'Medium',
      IssuePriority.high => 'High',
      IssuePriority.critical => 'Critical',
    };
  }

  static Color priorityColor(IssuePriority priority) {
    return switch (priority) {
      IssuePriority.low => const Color(0xFF2E7D32),
      IssuePriority.medium => const Color(0xFFD9822B),
      IssuePriority.high => const Color(0xFFE65100),
      IssuePriority.critical => const Color(0xFFC62828),
    };
  }

  static String statusLabel(EnvironmentalIssueStatus status) {
    return switch (status) {
      EnvironmentalIssueStatus.reported => 'Reported',
      EnvironmentalIssueStatus.acknowledged => 'Acknowledged',
      EnvironmentalIssueStatus.inProgress => 'In Progress',
      EnvironmentalIssueStatus.resolutionSubmitted => 'Resolution Submitted',
      EnvironmentalIssueStatus.resolved => 'Resolved',
      EnvironmentalIssueStatus.closed => 'Closed',
    };
  }

  static Color statusColor(EnvironmentalIssueStatus status) {
    return switch (status) {
      EnvironmentalIssueStatus.reported => const Color(0xFF0277BD),
      EnvironmentalIssueStatus.acknowledged => const Color(0xFF00838F),
      EnvironmentalIssueStatus.inProgress => const Color(0xFF5E35B1),
      EnvironmentalIssueStatus.resolutionSubmitted => const Color(0xFF2E7D32),
      EnvironmentalIssueStatus.resolved => const Color(0xFF1E6F4A),
      EnvironmentalIssueStatus.closed => const Color(0xFF455A64),
    };
  }

  static String formatTimestamp(DateTime utcTime) {
    final local = utcTime.toLocal();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final hour12 = local.hour % 12 == 0 ? 12 : local.hour % 12;
    final amPm = local.hour >= 12 ? 'PM' : 'AM';
    final minute = local.minute.toString().padLeft(2, '0');
    return '${local.day} ${months[local.month - 1]} ${local.year}, '
        '$hour12:$minute $amPm';
  }
}
