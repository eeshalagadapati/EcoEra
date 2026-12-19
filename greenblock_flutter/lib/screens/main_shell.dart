// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../widgets/greenblock_bottom_nav_bar.dart';
import 'home_screen.dart';
import 'issues/issue_reporting_hub_screen.dart';
import 'tab_placeholder_screen.dart';

/// Root navigation shell hosting the five fixed bottom navigation tabs.
class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    this.initialIndex = 0,
    this.homeScreen,
    this.reportScreen,
  });

  final int initialIndex;

  /// Optional override used by widget tests to avoid live network calls.
  final Widget? homeScreen;

  /// Optional override for the Report tab in widget tests.
  final Widget? reportScreen;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _currentIndex = widget.initialIndex;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      widget.homeScreen ?? const HomeScreen(),
      const TabPlaceholderScreen(
        title: 'Map',
        icon: Icons.map_outlined,
      ),
      widget.reportScreen ?? const IssueReportingHubScreen(),
      const TabPlaceholderScreen(
        title: 'Events',
        icon: Icons.event_outlined,
      ),
      const TabPlaceholderScreen(
        title: 'Profile',
        icon: Icons.person_outline_rounded,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: GreenblockBottomNavBar(
        currentIndex: _currentIndex,
        onDestinationSelected: (index) {
          if (index == _currentIndex) return;
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}
