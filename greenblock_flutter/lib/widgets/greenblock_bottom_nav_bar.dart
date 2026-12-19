// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/greenblock_theme.dart';

/// Descriptor for a top-level tab in [GreenblockBottomNavBar].
class GreenblockNavItem {
  const GreenblockNavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.isCenterAction = false,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final bool isCenterAction;
}

/// Ordered list of the six primary navigation tabs.
const List<GreenblockNavItem> kGreenblockNavItems = [
  GreenblockNavItem(
    label: 'Home',
    icon: Icons.home_outlined,
    selectedIcon: Icons.home_rounded,
  ),
  GreenblockNavItem(
    label: 'Map',
    icon: Icons.map_outlined,
    selectedIcon: Icons.map_rounded,
  ),
  GreenblockNavItem(
    label: 'Games',
    icon: Icons.sports_esports_outlined,
    selectedIcon: Icons.sports_esports_rounded,
  ),
  GreenblockNavItem(
    label: 'Report',
    icon: Icons.report_outlined,
    selectedIcon: Icons.report_rounded,
    isCenterAction: true,
  ),
  GreenblockNavItem(
    label: 'Events',
    icon: Icons.event_outlined,
    selectedIcon: Icons.event_rounded,
  ),
  GreenblockNavItem(
    label: 'Profile',
    icon: Icons.person_outline_rounded,
    selectedIcon: Icons.person_rounded,
  ),
];

/// Fixed six-tab bottom navigation bar with a raised circular Report button.
class GreenblockBottomNavBar extends StatelessWidget {
  const GreenblockBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  static const double _barHeight = 68;
  static const double _centerRaise = 20;
  static const double _centerButtonSize = 56;
  static const int _centerIndex = 3;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final barSurface =
        theme.navigationBarTheme.backgroundColor ?? colorScheme.surface;
    final borderColor = GreenblockTheme.borderLight;

    return SizedBox(
      height: _barHeight + _centerRaise + bottomInset,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Full-width bar background extending cleanly into bottom safe area.
          Positioned(
            left: 0,
            right: 0,
            top: _centerRaise,
            bottom: 0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: barSurface,
                border: Border(
                  top: BorderSide(color: borderColor),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: theme.brightness == Brightness.dark ? 0.28 : 0.06,
                    ),
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.only(bottom: bottomInset),
                child: Align(
                  alignment: Alignment.center,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 680),
                    child: Row(
                      children: [
                        for (var i = 0; i < kGreenblockNavItems.length; i++)
                          Expanded(
                            child: i == _centerIndex
                                ? _CenterTabLabelSlot(
                                    label: kGreenblockNavItems[i].label,
                                    isSelected: currentIndex == i,
                                    onTap: () => onDestinationSelected(i),
                                  )
                                : _RegularNavTab(
                                    item: kGreenblockNavItems[i],
                                    isSelected: currentIndex == i,
                                    onTap: () => onDestinationSelected(i),
                                  ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Raised circular Report button aligned directly over the Report slot.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: _centerButtonSize,
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Row(
                  children: [
                    for (var i = 0; i < kGreenblockNavItems.length; i++)
                      Expanded(
                        child: i == _centerIndex
                            ? Center(
                                child: _RaisedReportButton(
                                  item: kGreenblockNavItems[_centerIndex],
                                  isSelected: currentIndex == _centerIndex,
                                  barSurface: barSurface,
                                  onTap: () =>
                                      onDestinationSelected(_centerIndex),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RegularNavTab extends StatelessWidget {
  const _RegularNavTab({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  final GreenblockNavItem item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final indicatorColor =
        theme.navigationBarTheme.indicatorColor ??
        colorScheme.primary.withValues(alpha: 0.14);
    final activeColor = GreenblockTheme.charcoal;
    final inactiveColor = colorScheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: isSelected,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: GreenblockTheme.pillRadius,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                width: 42,
                height: 30,
                decoration: BoxDecoration(
                  color: isSelected ? indicatorColor : Colors.transparent,
                  borderRadius: GreenblockTheme.pillRadius,
                ),
                child: Icon(
                  isSelected ? item.selectedIcon : item.icon,
                  size: 22,
                  color: isSelected ? activeColor : inactiveColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                  color: isSelected ? activeColor : inactiveColor,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CenterTabLabelSlot extends StatelessWidget {
  const _CenterTabLabelSlot({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final labelColor = isSelected
        ? GreenblockTheme.charcoal
        : colorScheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: GreenblockTheme.pillRadius,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: labelColor,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RaisedReportButton extends StatelessWidget {
  const _RaisedReportButton({
    required this.item,
    required this.isSelected,
    required this.barSurface,
    required this.onTap,
  });

  final GreenblockNavItem item;
  final bool isSelected;
  final Color barSurface;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fillColor = isSelected
        ? GreenblockTheme.limeAccent
        : GreenblockTheme.charcoal;
    final iconColor = isSelected
        ? GreenblockTheme.charcoal
        : GreenblockTheme.limeAccent;

    return Semantics(
      button: true,
      selected: isSelected,
      label: item.label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedScale(
          scale: isSelected ? 1.06 : 1.0,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: GreenblockBottomNavBar._centerButtonSize,
            height: GreenblockBottomNavBar._centerButtonSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: fillColor,
              border: Border.all(
                color: barSurface,
                width: 4,
              ),
              boxShadow: [
                BoxShadow(
                  color: fillColor.withValues(alpha: 0.34),
                  blurRadius: isSelected ? 16 : 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Icon(
              isSelected ? item.selectedIcon : item.icon,
              color: iconColor,
              size: 27,
            ),
          ),
        ),
      ),
    );
  }
}
