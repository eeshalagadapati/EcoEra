// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../../client.dart';
import '../../theme/greenblock_theme.dart';
import 'waste_sort_data.dart';

typedef LoadWasteItemsFn = Future<List<WasteSortItem>> Function();
typedef SubmitWasteSessionFn =
    Future<WasteSortSessionResult> Function(SubmitWasteSortRequest request);
typedef LoadRecentWasteSessionsFn = Future<List<WasteSortSession>> Function();

/// Interactive EcoEra educational waste-sorting mini-game ("Sort It Right").
///
/// Sessions represent educational participation only and are stored separately
/// from verified sustainability actions or Eco-City ledger points.
class SortItRightScreen extends StatefulWidget {
  const SortItRightScreen({
    super.key,
    this.loadItems,
    this.submitSession,
    this.loadRecentSessions,
    this.playerIdentifier = 'ecoera-guest',
    this.userProfileId,
  });

  final LoadWasteItemsFn? loadItems;
  final SubmitWasteSessionFn? submitSession;
  final LoadRecentWasteSessionsFn? loadRecentSessions;
  final String? playerIdentifier;
  final int? userProfileId;

  @override
  State<SortItRightScreen> createState() => _SortItRightScreenState();
}

class _SortItRightScreenState extends State<SortItRightScreen> {
  List<WasteSortItem> _items = fallbackWasteSortItems();
  List<WasteSortSession> _recentSessions = const [];
  final List<WasteSortAnswer> _answers = [];

  int _currentIndex = 0;
  int _score = 0;
  int _correctCount = 0;
  WasteBinType? _selectedBin;
  bool _isComplete = false;
  bool _isLoadingCatalog = false;
  bool _isSaving = false;
  bool _savedToServer = false;
  String? _statusNotice;
  SubmitWasteSortRequest? _pendingRequest;

  @override
  void initState() {
    super.initState();
    _bootstrapCatalog();
  }

  Future<void> _bootstrapCatalog() async {
    setState(() => _isLoadingCatalog = true);
    try {
      final loader = widget.loadItems ?? () => client.wasteSort.getItems();
      final remoteItems = await loader();
      if (!mounted) return;
      if (remoteItems.isNotEmpty) {
        setState(() {
          _items = remoteItems;
          _statusNotice = null;
        });
      }
      await _refreshRecentSessions();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _items = fallbackWasteSortItems();
        _statusNotice =
            'Offline mode: playing with EcoEra’s local item list. We will try saving your result when you finish.';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoadingCatalog = false);
      }
    }
  }

  Future<void> _refreshRecentSessions() async {
    try {
      final loader =
          widget.loadRecentSessions ??
          () => client.wasteSort.getRecentSessions(
            userProfileId: widget.userProfileId,
            playerIdentifier: widget.playerIdentifier,
            limit: 5,
          );
      final sessions = await loader();
      if (!mounted) return;
      setState(() => _recentSessions = sessions);
    } catch (_) {
      // Non-blocking: game stays fully playable without history.
    }
  }

  void _chooseBin(WasteBinType bin) {
    if (_isComplete || _selectedBin != null || _items.isEmpty) return;

    final item = _items[_currentIndex];
    final isCorrect = bin == item.correctBin;

    setState(() {
      _selectedBin = bin;
      _answers.add(WasteSortAnswer(itemKey: item.itemKey, selectedBin: bin));
      if (isCorrect) {
        _correctCount += 1;
        _score += kLocalPointsPerCorrect;
      }
    });
  }

  Future<void> _nextStep() async {
    if (_currentIndex + 1 < _items.length) {
      setState(() {
        _currentIndex += 1;
        _selectedBin = null;
      });
      return;
    }

    final request = SubmitWasteSortRequest(
      userProfileId: widget.userProfileId,
      playerIdentifier: widget.playerIdentifier,
      answers: List<WasteSortAnswer>.from(_answers),
      clientCompletedAt: DateTime.now().toUtc(),
    );

    setState(() {
      _isComplete = true;
      _pendingRequest = request;
      _savedToServer = false;
    });

    await _saveSession(request);
  }

  Future<void> _saveSession(SubmitWasteSortRequest request) async {
    setState(() => _isSaving = true);
    try {
      final submitter =
          widget.submitSession ?? (req) => client.wasteSort.submitSession(req);
      final result = await submitter(request);
      if (!mounted) return;
      setState(() {
        _score = result.session.score;
        _correctCount = result.session.correctCount;
        _savedToServer = true;
        _pendingRequest = null;
        _statusNotice = null;
        _isSaving = false;
      });
      await _refreshRecentSessions();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _savedToServer = false;
        _statusNotice =
            'Could not reach the EcoEra server. Your session result is kept here so you can retry saving.';
        _isSaving = false;
      });
    }
  }

  void _playAgain() {
    setState(() {
      _answers.clear();
      _currentIndex = 0;
      _score = 0;
      _correctCount = 0;
      _selectedBin = null;
      _isComplete = false;
      _savedToServer = false;
      _pendingRequest = null;
      _statusNotice = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: GreenblockTheme.controlRadius,
              ),
              child: const Icon(
                Icons.sports_esports_rounded,
                color: GreenblockTheme.limeAccent,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sort It Right',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    height: 1.05,
                  ),
                ),
                Text(
                  'EcoEra · Educational Game',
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
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: const BoxDecoration(
                color: GreenblockTheme.limeAccent,
                borderRadius: GreenblockTheme.pillRadius,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.star_rounded,
                    size: 16,
                    color: GreenblockTheme.charcoal,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$_score pts',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: GreenblockTheme.charcoal,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_statusNotice != null && !_isComplete) ...[
                  _NoticeBanner(
                    icon: Icons.wifi_off_rounded,
                    message: _statusNotice!,
                    tone: colorScheme.secondary,
                  ),
                  const SizedBox(height: 12),
                ],
                if (_isLoadingCatalog && _items.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_isComplete)
                  _buildSummaryView(context)
                else
                  _buildRoundView(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoundView(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final item = _items[_currentIndex];
    final total = _items.length;
    final progress = (_currentIndex + (_selectedBin != null ? 1 : 0)) / total;
    final answered = _selectedBin != null;
    final isCorrect = _selectedBin == item.correctBin;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              'Item ${_currentIndex + 1} of $total',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: GreenblockTheme.controlRadius,
              ),
              child: Text(
                'Practice game',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: GreenblockTheme.controlRadius,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: progress),
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return LinearProgressIndicator(
                value: value,
                minHeight: 8,
                backgroundColor: colorScheme.primary.withValues(alpha: 0.12),
                valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 260),
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.96, end: 1.0).animate(animation),
                child: child,
              ),
            );
          },
          child: _DraggableItemCard(
            key: ValueKey(item.itemKey),
            item: item,
            canDrag: !answered,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          answered ? 'Sorted!' : 'Drag to a bin or tap one below',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final useVertical = constraints.maxWidth < 340;
            if (useVertical) {
              return Column(
                children: [
                  for (var i = 0; i < kWasteBins.length; i++) ...[
                    _WasteBinTarget(
                      meta: kWasteBins[i],
                      enabled: !answered,
                      selectedBin: _selectedBin,
                      correctBin: item.correctBin,
                      compact: true,
                      onDropOrTap: () => _chooseBin(kWasteBins[i].type),
                    ),
                    if (i < kWasteBins.length - 1) const SizedBox(height: 10),
                  ],
                ],
              );
            }
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < kWasteBins.length; i++) ...[
                    Expanded(
                      child: _WasteBinTarget(
                        meta: kWasteBins[i],
                        enabled: !answered,
                        selectedBin: _selectedBin,
                        correctBin: item.correctBin,
                        compact: false,
                        onDropOrTap: () => _chooseBin(kWasteBins[i].type),
                      ),
                    ),
                    if (i < kWasteBins.length - 1) const SizedBox(width: 10),
                  ],
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          child: answered
              ? _FeedbackCard(
                  isCorrect: isCorrect,
                  correctBin: binMetaFor(item.correctBin),
                  explanation: item.explanation,
                  isLastItem: _currentIndex + 1 == total,
                  onContinue: _nextStep,
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildSummaryView(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final total = _items.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colorScheme.primary.withValues(alpha: 0.12),
                  ),
                  child: Icon(
                    _correctCount == total
                        ? Icons.emoji_events_rounded
                        : Icons.eco_rounded,
                    size: 36,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Round complete!',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  encouragingMessageFor(_correctCount, total),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    _SummaryStatTile(
                      label: 'Score',
                      value: '$_score pts',
                      color: colorScheme.secondary,
                    ),
                    _SummaryStatTile(
                      label: 'Sorted right',
                      value: '$_correctCount / $total',
                      color: colorScheme.primary,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.08),
                    borderRadius: GreenblockTheme.controlRadius,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.school_outlined,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Educational game participation only — separate from verified EcoEra sustainability actions.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                if (_isSaving)
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      SizedBox(width: 8),
                      Text('Saving session to EcoEra...'),
                    ],
                  )
                else if (_savedToServer)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cloud_done_rounded,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Session saved to EcoEra',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  )
                else if (_statusNotice != null) ...[
                  _NoticeBanner(
                    icon: Icons.cloud_off_rounded,
                    message: _statusNotice!,
                    tone: colorScheme.secondary,
                  ),
                  if (_pendingRequest != null) ...[
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: () => _saveSession(_pendingRequest!),
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Retry save'),
                    ),
                  ],
                ],
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _playAgain,
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('Play again'),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_recentSessions.isNotEmpty) ...[
          const SizedBox(height: 20),
          Text(
            'Recent game sessions',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var i = 0; i < _recentSessions.length; i++) ...[
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colorScheme.primary.withValues(
                        alpha: 0.12,
                      ),
                      child: Icon(
                        Icons.school_rounded,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                    ),
                    title: Text(
                      '${_recentSessions[i].correctCount} / ${_recentSessions[i].totalQuestions} sorted correctly',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text('Educational game participation'),
                    trailing: Text(
                      '${_recentSessions[i].score} pts',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: colorScheme.secondary,
                      ),
                    ),
                  ),
                  if (i < _recentSessions.length - 1) const Divider(height: 1),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _DraggableItemCard extends StatelessWidget {
  const _DraggableItemCard({
    super.key,
    required this.item,
    required this.canDrag,
  });

  final WasteSortItem item;
  final bool canDrag;

  @override
  Widget build(BuildContext context) {
    final card = _ItemVisualCard(item: item, dragging: false);
    if (!canDrag) return card;

    return Draggable<WasteSortItem>(
      data: item,
      feedback: Material(
        color: Colors.transparent,
        child: SizedBox(
          width: 240,
          child: _ItemVisualCard(item: item, dragging: true),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.35,
        child: card,
      ),
      child: card,
    );
  }
}

class _ItemVisualCard extends StatelessWidget {
  const _ItemVisualCard({
    required this.item,
    required this.dragging,
  });

  final WasteSortItem item;
  final bool dragging;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: dragging ? 10 : 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colorScheme.primary.withValues(alpha: 0.11),
              ),
              child: Icon(
                wasteItemIconFor(item.iconKey),
                size: 36,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              item.name,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WasteBinTarget extends StatelessWidget {
  const _WasteBinTarget({
    required this.meta,
    required this.enabled,
    required this.selectedBin,
    required this.correctBin,
    required this.compact,
    required this.onDropOrTap,
  });

  final WasteBinMeta meta;
  final bool enabled;
  final WasteBinType? selectedBin;
  final WasteBinType correctBin;
  final bool compact;
  final VoidCallback onDropOrTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAnswered = selectedBin != null;
    final isChosen = selectedBin == meta.type;
    final isCorrectBin = correctBin == meta.type;

    return DragTarget<WasteSortItem>(
      onWillAcceptWithDetails: (_) => enabled,
      onAcceptWithDetails: (_) => onDropOrTap(),
      builder: (context, candidateData, _) {
        final isHovering = candidateData.isNotEmpty;
        Color borderColor = theme.brightness == Brightness.dark
            ? GreenblockTheme.darkBorder
            : GreenblockTheme.lightBorder;
        Color backgroundColor = theme.colorScheme.surface;
        final successColor = theme.brightness == Brightness.dark
            ? GreenblockTheme.successDark
            : GreenblockTheme.successLight;

        if (isHovering) {
          borderColor = meta.color;
          backgroundColor = meta.color.withValues(alpha: 0.14);
        } else if (isAnswered && isCorrectBin) {
          borderColor = successColor;
          backgroundColor = successColor.withValues(alpha: 0.14);
        } else if (isAnswered && isChosen && !isCorrectBin) {
          borderColor = theme.colorScheme.secondary;
          backgroundColor = theme.colorScheme.secondary.withValues(alpha: 0.12);
        }

        return Semantics(
          button: true,
          enabled: enabled,
          label: '${meta.label} bin',
          child: Material(
            color: backgroundColor,
            borderRadius: GreenblockTheme.controlRadius,
            child: InkWell(
              onTap: enabled ? onDropOrTap : null,
              borderRadius: GreenblockTheme.controlRadius,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                constraints: BoxConstraints(minHeight: compact ? 60 : 102),
                padding: EdgeInsets.symmetric(
                  horizontal: compact ? 16 : 10,
                  vertical: compact ? 10 : 12,
                ),
                decoration: BoxDecoration(
                  borderRadius: GreenblockTheme.controlRadius,
                  border: Border.all(
                    color: borderColor,
                    width: (isHovering || (isAnswered && isCorrectBin))
                        ? 2.2
                        : 1.2,
                  ),
                ),
                child: compact
                    ? Row(
                        children: [
                          Icon(meta.icon, color: meta.color, size: 28),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  meta.label,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  meta.shortHint,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: meta.color.withValues(alpha: 0.14),
                            ),
                            child: Icon(meta.icon, color: meta.color, size: 24),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            meta.label,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            meta.shortHint,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FeedbackCard extends StatelessWidget {
  const _FeedbackCard({
    required this.isCorrect,
    required this.correctBin,
    required this.explanation,
    required this.isLastItem,
    required this.onContinue,
  });

  final bool isCorrect;
  final WasteBinMeta correctBin;
  final String explanation;
  final bool isLastItem;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = isCorrect
        ? (theme.brightness == Brightness.dark
              ? GreenblockTheme.successDark
              : GreenblockTheme.successLight)
        : theme.colorScheme.secondary;

    return Card(
      color: accent.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: GreenblockTheme.controlRadius,
        side: BorderSide(color: accent.withValues(alpha: 0.45)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  isCorrect
                      ? Icons.check_circle_rounded
                      : Icons.lightbulb_outline_rounded,
                  color: accent,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isCorrect
                        ? 'Nice sorting! +$kLocalPointsPerCorrect pts'
                        : 'Good try! Belongs in ${correctBin.label}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: accent,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              explanation,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: onContinue,
              icon: Icon(
                isLastItem ? Icons.flag_rounded : Icons.arrow_forward_rounded,
              ),
              label: Text(isLastItem ? 'See results' : 'Next item'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryStatTile extends StatelessWidget {
  const _SummaryStatTile({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 132),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: GreenblockTheme.controlRadius,
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _NoticeBanner extends StatelessWidget {
  const _NoticeBanner({
    required this.icon,
    required this.message,
    required this.tone,
  });

  final IconData icon;
  final String message;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.12),
        borderRadius: GreenblockTheme.controlRadius,
        border: Border.all(color: tone.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: tone),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
