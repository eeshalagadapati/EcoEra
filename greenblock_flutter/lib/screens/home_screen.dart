// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../client.dart';
import '../theme/greenblock_theme.dart';
import '../utils/mission_style.dart';
import '../widgets/leaderboard_view.dart';
import '../widgets/mission_card.dart';
import '../widgets/player_dialogs.dart';
import '../widgets/progress_hero_card.dart';

/// Main dashboard screen for the Greenblock Neighbourhood Challenge.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const List<String> _categories = [
    'All',
    'Waste',
    'Energy',
    'Transport',
    'Water',
    'Community',
  ];

  static const List<String> _monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  NeighborhoodSnapshot? _snapshot;
  int? _activeNeighborId;
  String _selectedCategory = 'All';
  int _selectedTab = 0;
  bool _isLoading = true;
  int? _completingMissionId;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadSnapshot();
  }

  Future<void> _loadSnapshot({int? neighborId}) async {
    setState(() {
      _isLoading = _snapshot == null;
      _errorMessage = null;
    });

    try {
      final snapshot = await client.game.getSnapshot(
        neighborId: neighborId ?? _activeNeighborId,
      );
      if (!mounted) return;
      setState(() {
        _snapshot = snapshot;
        _activeNeighborId = snapshot.activeNeighbor.id;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage =
            'Could not reach the Greenblock server. Make sure the backend is running.\n$error';
        _isLoading = false;
      });
    }
  }

  Future<void> _handleCompleteMission(MissionStatus status) async {
    final activeId = _snapshot?.activeNeighbor.id;
    final missionId = status.mission.id;
    if (activeId == null || missionId == null || status.isCompleted) return;

    final dialog = await showCompleteMissionDialog(context, status.mission);
    if (!dialog.confirmed || !mounted) return;

    setState(() => _completingMissionId = missionId);

    try {
      final result = await client.game.completeMission(
        neighborId: activeId,
        missionId: missionId,
        note: dialog.note,
      );
      if (!mounted) return;
      setState(() {
        _snapshot = result.snapshot;
        _activeNeighborId = result.snapshot.activeNeighbor.id;
        _completingMissionId = null;
      });

      final messenger = ScaffoldMessenger.of(context);
      messenger.clearSnackBars();
      messenger.showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            result.alreadyCompleted
                ? 'You already completed "${status.mission.title}".'
                : '+${result.pointsAwarded} pts awarded! '
                      '${result.updatedNeighbor.displayName} now has '
                      '${result.updatedNeighbor.totalPoints} pts.',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _completingMissionId = null);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Failed to save completion: $error'),
        ),
      );
    }
  }

  Future<void> _handleJoinNeighborhood(String name, String street) async {
    try {
      final created = await client.game.joinNeighborhood(
        displayName: name,
        street: street,
      );
      if (!mounted) return;
      await _loadSnapshot(neighborId: created.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Welcome to Greenblock, ${created.displayName}!'),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Could not join neighbourhood: $error'),
        ),
      );
    }
  }

  void _openNeighborSwitcher() {
    final snapshot = _snapshot;
    if (snapshot == null) return;
    showNeighborSwitcherSheet(
      context: context,
      neighbors: snapshot.leaderboard,
      activeNeighborId: snapshot.activeNeighbor.id,
      onSelect: (neighbor) => _loadSnapshot(neighborId: neighbor.id),
      onJoin: _handleJoinNeighborhood,
    );
  }

  List<MissionStatus> _filteredMissions(List<MissionStatus> missions) {
    if (_selectedCategory == 'All') return missions;
    return missions
        .where((item) => item.mission.category == _selectedCategory)
        .toList();
  }

  String _currentPeriodLabel() {
    final now = DateTime.now();
    return '${_monthNames[now.month - 1]} ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final snapshot = _snapshot;

    return Scaffold(
      backgroundColor: GreenblockTheme.canvas,
      body: SafeArea(
        bottom: false,
        child: _buildBody(context, snapshot),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, NeighborhoodSnapshot? snapshot) {
    final isCompact = MediaQuery.sizeOf(context).width < 900;

    return Row(
      children: [
        if (snapshot != null)
          Flexible(
            child: InkWell(
              onTap: _openNeighborSwitcher,
              borderRadius: GreenblockTheme.pillRadius,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: colorFromHex(
                        snapshot.activeNeighbor.avatarColorHex,
                      ),
                      child: Text(
                        initialsFor(snapshot.activeNeighbor.displayName),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            snapshot.activeNeighbor.displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: GreenblockTheme.charcoal,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              height: 1.15,
                            ),
                          ),
                          Text(
                            snapshot.activeNeighbor.street,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: GreenblockTheme.textMuted,
                              fontSize: 12,
                              height: 1.15,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: GreenblockTheme.charcoal,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          )
        else if (isCompact)
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: GreenblockTheme.charcoal,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: const Icon(
                  Icons.eco_rounded,
                  color: GreenblockTheme.limeAccent,
                  size: 19,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Greenblock',
                style: TextStyle(
                  color: GreenblockTheme.charcoal,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        const Spacer(),
        Tooltip(
          message: 'Refresh dashboard',
          child: Material(
            color: GreenblockTheme.cardSurface,
            shape: const CircleBorder(
              side: BorderSide(color: GreenblockTheme.borderLight),
            ),
            child: InkWell(
              onTap: () => _loadSnapshot(),
              customBorder: const CircleBorder(),
              child: const SizedBox(
                width: 40,
                height: 40,
                child: Icon(
                  Icons.refresh_rounded,
                  color: GreenblockTheme.charcoal,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeadingRow(BuildContext context) {
    final periodLabel = _currentPeriodLabel();
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 560;
        final heading = const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Neighbourhood Challenge',
              style: TextStyle(
                color: GreenblockTheme.charcoal,
                fontSize: 28,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.7,
                height: 1.1,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Complete practical sustainability actions with your block.',
              style: TextStyle(
                color: GreenblockTheme.textMuted,
                fontSize: 13,
              ),
            ),
          ],
        );

        final periodBadge = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              periodLabel,
              style: const TextStyle(
                color: GreenblockTheme.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: GreenblockTheme.cardSurface,
                borderRadius: GreenblockTheme.pillRadius,
                border: Border.all(color: GreenblockTheme.borderLight),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'This Month',
                    style: TextStyle(
                      color: GreenblockTheme.charcoal,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );

        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              heading,
              const SizedBox(height: 12),
              periodBadge,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(child: heading),
            const SizedBox(width: 16),
            periodBadge,
          ],
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, NeighborhoodSnapshot? snapshot) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null && snapshot == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.cloud_off_rounded,
                      size: 42,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Connection needed',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () => _loadSnapshot(),
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    if (snapshot == null) {
      return const SizedBox.shrink();
    }

    final filtered = _filteredMissions(snapshot.missions);
    final openCount = snapshot.missions
        .where((item) => !item.isCompleted)
        .length;

    return RefreshIndicator(
      onRefresh: () => _loadSnapshot(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 32),
        children: [
          _buildTopBar(context, snapshot),
          const SizedBox(height: 20),
          _buildHeadingRow(context),
          const SizedBox(height: 20),
          ProgressHeroCard(
            totalPoints: snapshot.totalPoints,
            goalPoints: snapshot.goalPoints,
            totalMissionsCompleted: snapshot.totalMissionsCompleted,
            totalCo2SavedKg: snapshot.totalCo2SavedKg,
            activePlayerName: snapshot.activeNeighbor.displayName,
            activePlayerPoints: snapshot.activeNeighbor.totalPoints,
            activePlayerCompleted: snapshot.activeNeighbor.missionsCompleted,
          ),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.centerLeft,
            child: SegmentedButton<int>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment<int>(
                  value: 0,
                  icon: Icon(Icons.task_alt_rounded, size: 18),
                  label: Text('Missions'),
                ),
                ButtonSegment<int>(
                  value: 1,
                  icon: Icon(Icons.leaderboard_rounded, size: 18),
                  label: Text('Leaderboard'),
                ),
              ],
              selected: {_selectedTab},
              onSelectionChanged: (selection) =>
                  setState(() => _selectedTab = selection.first),
            ),
          ),
          const SizedBox(height: 18),
          if (_selectedTab == 0) ...[
            Row(
              children: [
                Text(
                  'Sustainability missions',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: GreenblockTheme.charcoal,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: openCount == 0
                        ? GreenblockTheme.limeAccent
                        : GreenblockTheme.cardSurface,
                    borderRadius: GreenblockTheme.pillRadius,
                    border: Border.all(color: GreenblockTheme.borderLight),
                  ),
                  child: Text(
                    openCount == 0
                        ? 'All complete!'
                        : '$openCount open for you',
                    style: const TextStyle(
                      color: GreenblockTheme.charcoal,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final selected = category == _selectedCategory;
                  return ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    showCheckmark: false,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = category),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            if (filtered.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Text(
                      'No missions in this category yet.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ),
              )
            else
              _ResponsiveMissionGrid(
                missions: filtered,
                completingMissionId: _completingMissionId,
                onComplete: _handleCompleteMission,
              ),
          ] else ...[
            LeaderboardView(
              leaderboard: snapshot.leaderboard,
              activeNeighborId: snapshot.activeNeighbor.id,
              recentActivity: snapshot.recentActivity,
              onSelectNeighbor: (neighbor) {
                _loadSnapshot(neighborId: neighbor.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    behavior: SnackBarBehavior.floating,
                    content: Text('Now playing as ${neighbor.displayName}.'),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _ResponsiveMissionGrid extends StatelessWidget {
  const _ResponsiveMissionGrid({
    required this.missions,
    required this.completingMissionId,
    required this.onComplete,
  });

  final List<MissionStatus> missions;
  final int? completingMissionId;
  final ValueChanged<MissionStatus> onComplete;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useTwoColumns = constraints.maxWidth >= 700;
        if (!useTwoColumns) {
          return Column(
            children: [
              for (var i = 0; i < missions.length; i++) ...[
                MissionCard(
                  status: missions[i],
                  isBusy: completingMissionId == missions[i].mission.id,
                  onComplete: () => onComplete(missions[i]),
                ),
                if (i < missions.length - 1) const SizedBox(height: 12),
              ],
            ],
          );
        }

        final rows = <Widget>[];
        for (var i = 0; i < missions.length; i += 2) {
          final hasSecond = i + 1 < missions.length;
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: MissionCard(
                      status: missions[i],
                      isBusy: completingMissionId == missions[i].mission.id,
                      onComplete: () => onComplete(missions[i]),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: hasSecond
                        ? MissionCard(
                            status: missions[i + 1],
                            isBusy:
                                completingMissionId ==
                                missions[i + 1].mission.id,
                            onComplete: () => onComplete(missions[i + 1]),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          );
          if (i + 2 < missions.length) {
            rows.add(const SizedBox(height: 14));
          }
        }
        return Column(children: rows);
      },
    );
  }
}
