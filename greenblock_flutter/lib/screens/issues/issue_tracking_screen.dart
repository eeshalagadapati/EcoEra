// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../../services/issue_reporting_service.dart';
import '../../utils/issue_style.dart';
import '../../widgets/issues/issue_location_map.dart';

/// Detailed complaint view and database-driven chronological status timeline.
class IssueTrackingScreen extends StatefulWidget {
  const IssueTrackingScreen({
    super.key,
    required this.issueId,
    this.initialDetail,
  });

  final int issueId;
  final IssueDetail? initialDetail;

  @override
  State<IssueTrackingScreen> createState() => _IssueTrackingScreenState();
}

class _IssueTrackingScreenState extends State<IssueTrackingScreen> {
  IssueDetail? _detail;
  bool _isLoading = true;
  String? _errorMessage;

  static const List<
    ({EnvironmentalIssueStatus status, String label, String subtitle})
  >
  _expectedStages = [
    (
      status: EnvironmentalIssueStatus.reported,
      label: 'Report Submitted',
      subtitle: 'Logged inside EcoEra with GPS & photo evidence.',
    ),
    (
      status: EnvironmentalIssueStatus.acknowledged,
      label: 'Complaint Acknowledged',
      subtitle: 'Report reviewed and accepted for follow-up.',
    ),
    (
      status: EnvironmentalIssueStatus.inProgress,
      label: 'Work Started',
      subtitle: 'Cleanup or remediation work is currently underway.',
    ),
    (
      status: EnvironmentalIssueStatus.resolutionSubmitted,
      label: 'Resolution Evidence Submitted',
      subtitle: 'Resolution details and supporting proof recorded.',
    ),
    (
      status: EnvironmentalIssueStatus.resolved,
      label: 'Resolved',
      subtitle: 'Environmental issue confirmed resolved.',
    ),
    (
      status: EnvironmentalIssueStatus.closed,
      label: 'Complaint Closed',
      subtitle: 'Lifecycle completed and archived.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _detail = widget.initialDetail;
    _isLoading = widget.initialDetail == null;
    _refreshIssue();
  }

  Future<void> _refreshIssue() async {
    setState(() {
      _isLoading = _detail == null;
      _errorMessage = null;
    });

    try {
      final fetched = await IssueReportingService.instance.fetchIssueById(
        widget.issueId,
      );
      if (!mounted) return;
      setState(() {
        _detail = fetched;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Could not load complaint details: $error';
      });
    }
  }

  void _openFullImage(String url) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            InteractiveViewer(
              child: Image.network(
                IssueStyle.resolveMediaUrl(url),
                fit: BoxFit.contain,
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton.filled(
                onPressed: () => Navigator.of(dialogContext).pop(),
                icon: const Icon(Icons.close_rounded),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final detail = _detail;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          detail?.issue.complaintId ?? 'Complaint Tracking',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh status',
            onPressed: _refreshIssue,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: _buildBody(theme, detail),
    );
  }

  Widget _buildBody(ThemeData theme, IssueDetail? detail) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (detail == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.error_outline_rounded,
                    size: 40,
                    color: theme.colorScheme.error,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _errorMessage ?? 'Complaint not found.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _refreshIssue,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final issue = detail.issue;
    final statusColor = IssueStyle.statusColor(issue.status);

    return RefreshIndicator(
      onRefresh: _refreshIssue,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header summary card with original photograph
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () => _openFullImage(issue.photoUrl),
                        child: SizedBox(
                          height: 215,
                          width: double.infinity,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                IssueStyle.resolveMediaUrl(issue.photoUrl),
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Container(
                                  color:
                                      theme.colorScheme.surfaceContainerHighest,
                                  child: const Center(
                                    child: Icon(Icons.image_outlined, size: 42),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 12,
                                left: 12,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.68),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    issue.complaintId,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),
                              if (detail.isOverdue)
                                Positioned(
                                  top: 12,
                                  right: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFC62828),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: const Text(
                                      'OVERDUE',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _Pill(
                                  label: IssueStyle.statusLabel(issue.status),
                                  color: statusColor,
                                ),
                                _Pill(
                                  label: IssueStyle.categoryLabel(
                                    issue.category,
                                  ),
                                  color: IssueStyle.categoryColor(
                                    issue.category,
                                  ),
                                ),
                                _Pill(
                                  label:
                                      '${IssueStyle.priorityLabel(issue.priority)} Priority',
                                  color: IssueStyle.priorityColor(
                                    issue.priority,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              issue.issueName,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              issue.description,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                height: 1.45,
                              ),
                            ),
                            const Divider(height: 24),
                            _InfoRow(
                              'Reported On',
                              IssueStyle.formatTimestamp(issue.createdAt),
                            ),
                            if (issue.slaDueAt != null)
                              _InfoRow(
                                'Target Resolution',
                                IssueStyle.formatTimestamp(issue.slaDueAt!),
                              ),
                            if (issue.resolvedAt != null)
                              _InfoRow(
                                'Resolution Submitted',
                                IssueStyle.formatTimestamp(issue.resolvedAt!),
                              ),
                            if (issue.verifiedAt != null)
                              _InfoRow(
                                'Resolved On',
                                IssueStyle.formatTimestamp(issue.verifiedAt!),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                // Location & map preview card
                _buildLocationCard(theme, issue),
                const SizedBox(height: 14),
                // Chronological activity timeline
                _buildTimelineCard(theme, detail),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLocationCard(ThemeData theme, EnvironmentalIssue issue) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Location & Coordinates',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            IssueLocationMap(
              latitude: issue.latitude,
              longitude: issue.longitude,
              gpsLatitude: issue.originalLatitude,
              gpsLongitude: issue.originalLongitude,
              accuracyMeters: issue.locationAccuracy,
              userSelectedPin: issue.locationManuallyCorrected,
              height: 175,
            ),
            const SizedBox(height: 12),
            _InfoRow('Village / Locality', issue.village),
            _InfoRow('Mandal', issue.mandal),
            _InfoRow('District', issue.district),
            _InfoRow('State & PIN', '${issue.state} - ${issue.pinCode}'),
            _InfoRow('Nearby Address', issue.nearbyAddress),
            if (issue.landmark != null && issue.landmark!.isNotEmpty)
              _InfoRow('Landmark', issue.landmark!),
            _InfoRow(
              'GPS Coordinates',
              '${issue.originalLatitude.toStringAsFixed(5)}, '
                  '${issue.originalLongitude.toStringAsFixed(5)} '
                  '(±${issue.locationAccuracy.toStringAsFixed(0)} m)',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineCard(ThemeData theme, IssueDetail detail) {
    final updates = detail.updates;
    final updatesByStatus = <EnvironmentalIssueStatus, IssueUpdate>{
      for (final u in updates) u.status: u,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.timeline_rounded,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Chronological Activity Timeline',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Track status milestones from submission through resolution.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            // Actual recorded database events
            for (var i = 0; i < updates.length; i++)
              _TimelineEntryRow(
                title: updates[i].title,
                subtitle: updates[i].notes,
                timestamp: IssueStyle.formatTimestamp(updates[i].createdAt),
                actorLabel: updates[i].actorLabel,
                color: IssueStyle.statusColor(updates[i].status),
                completed: true,
                isLast:
                    i == updates.length - 1 &&
                    detail.issue.status == EnvironmentalIssueStatus.closed,
              ),
            // Remaining upcoming stages not yet reached
            for (var i = 0; i < _expectedStages.length; i++)
              if (!updatesByStatus.containsKey(_expectedStages[i].status))
                _TimelineEntryRow(
                  title: _expectedStages[i].label,
                  subtitle: _expectedStages[i].subtitle,
                  timestamp: 'Pending',
                  actorLabel: null,
                  color: theme.colorScheme.outlineVariant,
                  completed: false,
                  isLast: i == _expectedStages.length - 1,
                ),
          ],
        ),
      ),
    );
  }
}

class _TimelineEntryRow extends StatelessWidget {
  const _TimelineEntryRow({
    required this.title,
    required this.subtitle,
    required this.timestamp,
    required this.actorLabel,
    required this.color,
    required this.completed,
    required this.isLast,
  });

  final String title;
  final String? subtitle;
  final String timestamp;
  final String? actorLabel;
  final Color color;
  final bool completed;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 26,
            child: Column(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: completed ? color : Colors.transparent,
                    border: Border.all(
                      color: completed
                          ? color
                          : theme.colorScheme.outlineVariant,
                      width: 2,
                    ),
                  ),
                  child: completed
                      ? const Icon(
                          Icons.check_rounded,
                          size: 10,
                          color: Colors.white,
                        )
                      : null,
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: completed
                          ? color.withValues(alpha: 0.4)
                          : theme.colorScheme.outlineVariant.withValues(
                              alpha: 0.5,
                            ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: completed
                                ? FontWeight.w800
                                : FontWeight.w600,
                            color: completed
                                ? null
                                : theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        timestamp,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  if (actorLabel != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      actorLabel!,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      subtitle!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
