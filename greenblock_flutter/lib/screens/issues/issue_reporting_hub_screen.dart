// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../../services/issue_reporting_service.dart';
import '../../services/resident_auth_service.dart';
import '../../utils/issue_style.dart';
import '../../utils/mission_style.dart';
import 'camera_capture_screen.dart';
import 'issue_tracking_screen.dart';

/// Descriptor for a My Reports status filter chip.
class IssueFilterOption {
  const IssueFilterOption({required this.key, required this.label});

  final String key;
  final String label;
}

const List<IssueFilterOption> kMyReportsFilters = [
  IssueFilterOption(key: 'all', label: 'All'),
  IssueFilterOption(key: 'reported', label: 'Reported'),
  IssueFilterOption(key: 'acknowledged', label: 'Acknowledged'),
  IssueFilterOption(key: 'in_progress', label: 'In Progress'),
  IssueFilterOption(key: 'resolved', label: 'Resolved'),
  IssueFilterOption(key: 'overdue', label: 'Overdue'),
];

/// Primary entry point for EcoEra's Issue Reporting & My Reports module.
class IssueReportingHubScreen extends StatefulWidget {
  const IssueReportingHubScreen({super.key});

  @override
  State<IssueReportingHubScreen> createState() =>
      _IssueReportingHubScreenState();
}

class _IssueReportingHubScreenState extends State<IssueReportingHubScreen> {
  String _selectedFilter = 'all';
  List<IssueDetail> _issues = const [];
  bool _isLoading = true;
  String? _errorMessage;
  int? _lastLoadedResidentId;

  @override
  void initState() {
    super.initState();
    ResidentSessionController.instance.addListener(_onSessionChanged);
    _loadMyIssues();
  }

  @override
  void dispose() {
    ResidentSessionController.instance.removeListener(_onSessionChanged);
    super.dispose();
  }

  void _onSessionChanged() {
    final currentId = ResidentSessionController.instance.activeResident?.id;
    if (currentId != null && currentId != _lastLoadedResidentId && mounted) {
      _loadMyIssues();
    }
  }

  Future<void> _loadMyIssues() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final resident = await ResidentSessionController.instance
          .ensureAuthenticated();
      if (!mounted) return;
      _lastLoadedResidentId = resident?.id;

      final items = await IssueReportingService.instance.fetchMyIssues(
        filterKey: _selectedFilter,
      );
      if (!mounted) return;
      setState(() {
        _issues = items;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage =
            'Could not load your reported issues from the EcoEra server.\n'
            '$error';
      });
    }
  }

  Future<void> _startNewIssueFlow() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => const CameraCaptureScreen(),
      ),
    );
    if (mounted) {
      _loadMyIssues();
    }
  }

  Future<void> _openIssueDetail(IssueDetail detail) async {
    if (detail.issue.id == null) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => IssueTrackingScreen(
          issueId: detail.issue.id!,
          initialDetail: detail,
        ),
      ),
    );
    if (mounted) {
      _loadMyIssues();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final resident = ResidentSessionController.instance.activeResident;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'EcoEra Issue Reporting',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            Text(
              'Civic Environmental Complaints',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        actions: [
          if (resident != null)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Chip(
                avatar: CircleAvatar(
                  backgroundColor: colorFromHex(resident.avatarColorHex),
                  child: Text(
                    initialsFor(resident.displayName),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                label: Text(
                  resident.displayName.split(' ').first,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          IconButton(
            tooltip: 'Refresh reports',
            onPressed: _loadMyIssues,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadMyIssues,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                _ReportIssueHeroCard(onStartReport: _startNewIssueFlow),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Text(
                      'My Reports',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    if (!_isLoading && _errorMessage == null)
                      Text(
                        '${_issues.length} ${_issues.length == 1 ? 'complaint' : 'complaints'}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 38,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: kMyReportsFilters.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final option = kMyReportsFilters[index];
                      final selected = option.key == _selectedFilter;
                      return ChoiceChip(
                        label: Text(option.label),
                        selected: selected,
                        onSelected: (_) {
                          if (_selectedFilter == option.key) return;
                          setState(() => _selectedFilter = option.key);
                          _loadMyIssues();
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 14),
                if (_isLoading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_errorMessage != null)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        children: [
                          Icon(
                            Icons.cloud_off_rounded,
                            size: 38,
                            color: theme.colorScheme.error,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            _errorMessage!,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodySmall,
                          ),
                          const SizedBox(height: 14),
                          FilledButton.icon(
                            onPressed: _loadMyIssues,
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (_issues.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(26),
                      child: Column(
                        children: [
                          Icon(
                            Icons.assignment_outlined,
                            size: 42,
                            color: theme.colorScheme.primary.withValues(
                              alpha: 0.7,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _selectedFilter == 'all'
                                ? 'No environmental complaints yet'
                                : 'No complaints match this filter',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _selectedFilter == 'all'
                                ? 'Capture a photo of an environmental issue in '
                                      'your neighbourhood to submit a report '
                                      'and track progress.'
                                : 'Try switching back to All to see every '
                                      'complaint you have submitted.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  for (final detail in _issues) ...[
                    _ReportedIssueCard(
                      detail: detail,
                      onTap: () => _openIssueDetail(detail),
                    ),
                    const SizedBox(height: 12),
                  ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReportIssueHeroCard extends StatelessWidget {
  const _ReportIssueHeroCard({required this.onStartReport});

  final VoidCallback onStartReport;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;

    return Card(
      color: dark ? const Color(0xFF173024) : const Color(0xFF1E6F4A),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.camera_alt_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Report an Environmental Issue',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Photo evidence · Auto GPS · Complaint tracking',
                        style: TextStyle(
                          color: Color(0xFFD5E9DC),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Text(
              'Spot overflowing bins, illegal dumping, blocked drains, or '
              'sanitation issues? Capture a live photo to log the problem '
              'and track its resolution.',
              style: TextStyle(
                color: Color(0xFFEAF5EE),
                fontSize: 13.5,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onStartReport,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF144D33),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.add_a_photo_rounded),
                label: const Text(
                  'Report an Issue',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportedIssueCard extends StatelessWidget {
  const _ReportedIssueCard({
    required this.detail,
    required this.onTap,
  });

  final IssueDetail detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final issue = detail.issue;
    final statusColor = IssueStyle.statusColor(issue.status);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 84,
                  height: 92,
                  child: Image.network(
                    IssueStyle.resolveMediaUrl(issue.photoUrl),
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: const Icon(Icons.image_outlined),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          issue.complaintId,
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const Spacer(),
                        if (detail.isOverdue)
                          Container(
                            margin: const EdgeInsets.only(right: 6),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFC62828),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: const Text(
                              'OVERDUE',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            IssueStyle.statusLabel(issue.status),
                            style: TextStyle(
                              color: statusColor,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      issue.issueName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${IssueStyle.categoryLabel(issue.category)} · '
                      '${issue.village}, ${issue.district}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      IssueStyle.formatTimestamp(issue.createdAt),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
