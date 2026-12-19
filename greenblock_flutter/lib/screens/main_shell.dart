// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../games/sort_it_right/sort_it_right_screen.dart';
import '../theme/greenblock_theme.dart';
import '../widgets/greenblock_bottom_nav_bar.dart';
import 'home_screen.dart';
import 'tab_placeholder_screen.dart';

/// Root responsive navigation shell.
///
/// Renders a desktop dashboard frame (pale lime backdrop, dark charcoal left
/// sidebar, light gray rounded main canvas) on widths >= 900px, and collapses
/// cleanly to the fixed bottom navigation bar on smaller screens.
class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    this.initialIndex = 0,
    this.homeScreen,
    this.gamesScreen,
  });

  final int initialIndex;

  /// Optional override used by widget tests to avoid live network calls.
  final Widget? homeScreen;

  /// Optional override used by widget tests to avoid live network calls.
  final Widget? gamesScreen;

  static const double desktopBreakpoint = 900;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _currentIndex = widget.initialIndex;

  void _selectIndex(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      widget.homeScreen ?? const HomeScreen(),
      const TabPlaceholderScreen(
        title: 'Map',
        icon: Icons.map_outlined,
      ),
      widget.gamesScreen ?? const SortItRightScreen(),
      const TabPlaceholderScreen(
        title: 'Report',
        icon: Icons.report_outlined,
      ),
      const TabPlaceholderScreen(
        title: 'Events',
        icon: Icons.event_outlined,
      ),
      const TabPlaceholderScreen(
        title: 'Profile',
        icon: Icons.person_outline_rounded,
      ),
    ];

    final content = IndexedStack(
      index: _currentIndex,
      children: pages,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= MainShell.desktopBreakpoint;
        if (!isDesktop) {
          return Scaffold(
            backgroundColor: GreenblockTheme.canvas,
            body: content,
            bottomNavigationBar: GreenblockBottomNavBar(
              currentIndex: _currentIndex,
              onDestinationSelected: _selectIndex,
            ),
          );
        }

        return Scaffold(
          backgroundColor: GreenblockTheme.limeBackdrop,
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1440),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: GreenblockTheme.charcoal,
                      borderRadius: GreenblockTheme.frameRadius,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.14),
                          blurRadius: 36,
                          offset: const Offset(0, 18),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        _DesktopSidebar(
                          currentIndex: _currentIndex,
                          onSelect: _selectIndex,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(0, 10, 10, 10),
                            child: ClipRRect(
                              borderRadius: GreenblockTheme.canvasRadius,
                              child: Material(
                                color: GreenblockTheme.canvas,
                                child: content,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DesktopSidebar extends StatelessWidget {
  const _DesktopSidebar({
    required this.currentIndex,
    required this.onSelect,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 226,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 26, 18, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: const BoxDecoration(
                      color: GreenblockTheme.limeAccent,
                      borderRadius: BorderRadius.all(Radius.circular(11)),
                    ),
                    child: const Icon(
                      Icons.eco_rounded,
                      color: GreenblockTheme.charcoal,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Greenblock',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Expanded(
              child: ListView.separated(
                itemCount: kGreenblockNavItems.length,
                separatorBuilder: (_, _) => const SizedBox(height: 6),
                itemBuilder: (context, index) {
                  final item = kGreenblockNavItems[index];
                  final isSelected = index == currentIndex;
                  return _SidebarNavItem(
                    item: item,
                    isSelected: isSelected,
                    onTap: () => onSelect(index),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            _SidebarGameCallout(
              isOnGames: currentIndex == 2,
              onOpenGames: () => onSelect(2),
            ),
          ],
        ),
      ),
    );
  }
}

class _SidebarNavItem extends StatefulWidget {
  const _SidebarNavItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  final GreenblockNavItem item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_SidebarNavItem> createState() => _SidebarNavItemState();
}

class _SidebarNavItemState extends State<_SidebarNavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isSelected = widget.isSelected;
    final background = isSelected
        ? Colors.white
        : (_hovered ? GreenblockTheme.charcoalElevated : Colors.transparent);
    final foreground = isSelected
        ? GreenblockTheme.charcoal
        : (_hovered ? Colors.white : const Color(0xFFB7BAC2));

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Semantics(
        button: true,
        selected: isSelected,
        label: widget.item.label,
        child: Material(
          color: background,
          borderRadius: GreenblockTheme.pillRadius,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: GreenblockTheme.pillRadius,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Icon(
                    isSelected ? widget.item.selectedIcon : widget.item.icon,
                    size: 20,
                    color: foreground,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: foreground,
                        fontSize: 14,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                  if (widget.item.isCenterAction)
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: GreenblockTheme.limeAccent,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add_rounded,
                        size: 14,
                        color: GreenblockTheme.charcoal,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SidebarGameCallout extends StatelessWidget {
  const _SidebarGameCallout({
    required this.isOnGames,
    required this.onOpenGames,
  });

  final bool isOnGames;
  final VoidCallback onOpenGames;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: GreenblockTheme.limeAccent,
        borderRadius: GreenblockTheme.cardRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: GreenblockTheme.charcoal.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.recycling_rounded,
                  size: 19,
                  color: GreenblockTheme.charcoal,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Sort It Right',
                  style: TextStyle(
                    color: GreenblockTheme.charcoal,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Practice waste sorting in a quick EcoEra mini-game.',
            style: TextStyle(
              color: GreenblockTheme.charcoal.withValues(alpha: 0.78),
              fontSize: 12,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onOpenGames,
              style: FilledButton.styleFrom(
                backgroundColor: GreenblockTheme.charcoal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: const RoundedRectangleBorder(
                  borderRadius: GreenblockTheme.pillRadius,
                ),
              ),
              child: Text(
                isOnGames ? 'Playing now' : 'Play mini-game',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
