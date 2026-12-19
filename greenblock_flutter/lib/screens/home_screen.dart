// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../client.dart';
import '../services/resident_auth_service.dart';
import '../utils/mission_style.dart';
import '../widgets/leaderboard_view.dart';
import '../widgets/mission_card.dart';
import '../widgets/player_dialogs.dart';
import '../widgets/progress_hero_card.dart';

/// Main screen for the Greenblock neighbourhood sustainability game.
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
      var targetNeighborId = neighborId ?? _activeNeighborId;
      if (targetNeighborId == null) {
        final restored = await ResidentSessionController.instance
            .ensureAuthenticated();
        targetNeighborId = restored?.id;
      }

      final snapshot = await client.game.getSnapshot(
        neighborId: targetNeighborId,
      );
      await ResidentSessionController.instance.ensureAuthenticated(
        preferredNeighborId: snapshot.activeNeighbor.id,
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
      final created = await ResidentSessionController.instance
          .joinAndAuthenticate(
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

  @override
  Widget build(BuildContext context) {
    final snapshot = _snapshot;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.eco_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Greenblock',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    height: 1.05,
                  ),
                ),
                Text(
                  'Neighbourhood Challenge',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          if (snapshot != null)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: ActionChip(
                avatar: CircleAvatar(
                  backgroundColor: colorFromHex(
                    snapshot.activeNeighbor.avatarColorHex,
                  ),
                  child: Text(
                    initialsFor(snapshot.activeNeighbor.displayName),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                label: Text(
                  snapshot.activeNeighbor.displayName.split(' ').first,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                onPressed: _openNeighborSwitcher,
              ),
            ),
          IconButton(
            tooltip: 'Refresh',
            onPressed: () => _loadSnapshot(),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: _buildBody(context, snapshot),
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
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 780),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              ProgressHeroCard(
                totalPoints: snapshot.totalPoints,
                goalPoints: snapshot.goalPoints,
                totalMissionsCompleted: snapshot.totalMissionsCompleted,
                totalCo2SavedKg: snapshot.totalCo2SavedKg,
                activePlayerName: snapshot.activeNeighbor.displayName,
                activePlayerPoints: snapshot.activeNeighbor.totalPoints,
                activePlayerCompleted:
                    snapshot.activeNeighbor.missionsCompleted,
              ),
              const SizedBox(height: 18),
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment<int>(
                    value: 0,
                    icon: Icon(Icons.task_alt_rounded),
                    label: Text('Missions'),
                  ),
                  ButtonSegment<int>(
                    value: 1,
                    icon: Icon(Icons.leaderboard_rounded),
                    label: Text('Leaderboard'),
                  ),
                ],
                selected: {_selectedTab},
                onSelectionChanged: (selection) =>
                    setState(() => _selectedTab = selection.first),
              ),
              const SizedBox(height: 20),
              if (_selectedTab == 0) ...[
                Row(
                  children: [
                    Text(
                      'Sustainability missions',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      openCount == 0
                          ? 'All complete!'
                          : '$openCount open for you',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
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
                    itemCount: _categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category = _categories[index];
                      final selected = category == _selectedCategory;
                      return ChoiceChip(
                        label: Text(category),
                        selected: selected,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = category),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 14),
                for (final status in filtered) ...[
                  MissionCard(
                    status: status,
                    isBusy: _completingMissionId == status.mission.id,
                    onComplete: () => _handleCompleteMission(status),
                  ),
                  const SizedBox(height: 12),
                ],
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
                        content: Text(
                          'Now playing as ${neighbor.displayName}.',
                        ),
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
