import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations_context.dart';
import '../l10n/generated/app_localizations.dart';

/// The five approved tabs, in shell branch order.
enum ShellTab {
  home('/home', Icons.home_outlined, Icons.home_rounded),
  courses('/courses', Icons.menu_book_outlined, Icons.menu_book_rounded),
  calendar(
    '/calendar',
    Icons.calendar_today_outlined,
    Icons.calendar_today_rounded,
  ),
  connect('/connect', Icons.people_outline_rounded, Icons.people_rounded),
  more('/more', Icons.more_horiz_rounded, Icons.more_horiz_rounded);

  const ShellTab(this.path, this.icon, this.selectedIcon);

  final String path;
  final IconData icon;
  final IconData selectedIcon;

  Key get key => ValueKey<String>('shell.tab.$name');

  String label(AppLocalizations l10n) => switch (this) {
    home => l10n.tabHome,
    courses => l10n.tabCourses,
    calendar => l10n.tabCalendar,
    connect => l10n.tabConnect,
    more => l10n.tabMore,
  };
}

class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  /// Widths at or above this use a navigation rail instead of a bottom bar.
  static const railBreakpoint = 840.0;

  final StatefulNavigationShell navigationShell;

  // Reselecting the current tab returns that tab to its root.
  void _select(int index) => navigationShell.goBranch(
    index,
    initialLocation: index == navigationShell.currentIndex,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final wide = MediaQuery.sizeOf(context).width >= railBreakpoint;
    if (wide) {
      return Scaffold(
        body: Row(
          children: <Widget>[
            NavigationRail(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _select,
              labelType: NavigationRailLabelType.all,
              destinations: <NavigationRailDestination>[
                for (final tab in ShellTab.values)
                  NavigationRailDestination(
                    icon: Icon(tab.icon, key: tab.key),
                    selectedIcon: Icon(tab.selectedIcon),
                    label: Text(tab.label(l10n)),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: navigationShell),
          ],
        ),
      );
    }
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _select,
        destinations: <NavigationDestination>[
          for (final tab in ShellTab.values)
            NavigationDestination(
              key: tab.key,
              icon: Icon(tab.icon),
              selectedIcon: Icon(tab.selectedIcon),
              label: tab.label(l10n),
            ),
        ],
      ),
    );
  }
}
