import 'package:flutter/material.dart';

import '../core/responsive/responsive.dart';
import '../core/theme/app_colors.dart';
import '../features/calendar/presentation/pages/calendar_page.dart';
import '../features/dashboard/presentation/pages/dashboard_page.dart';
import '../features/projects/presentation/pages/projects_page.dart';
import '../features/settings/presentation/pages/settings_page.dart';
import '../features/tasks/presentation/pages/today_page.dart';
import '../shared/widgets/app_sidebar.dart';
import '../shared/widgets/placeholder_page.dart';
import 'app_destination.dart';

/// Hosts the sidebar and the selected destination's page. On desktop the
/// sidebar is a fixed rail; on smaller screens it collapses into a drawer.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  AppDestination _selected = AppDestination.dashboard;

  void _select(AppDestination destination) {
    setState(() => _selected = destination);
    // Close the drawer if it is open (mobile/tablet).
    if (Navigator.of(context).canPop()) Navigator.of(context).pop();
  }

  Widget _pageFor(AppDestination destination) {
    return switch (destination) {
      AppDestination.dashboard => const DashboardPage(),
      AppDestination.today => const TodayPage(),
      AppDestination.upcoming => const CalendarPage(),
      AppDestination.settings => const SettingsPage(),
      AppDestination.projects => const ProjectsPage(),
      AppDestination.messages => const PlaceholderPage(
          title: 'Messages',
          icon: Icons.chat_bubble_outline,
        ),
      AppDestination.reports => const PlaceholderPage(
          title: 'Reports',
          icon: Icons.bar_chart_outlined,
        ),
      AppDestination.help => const PlaceholderPage(
          title: 'Help & Support',
          icon: Icons.help_outline,
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final page = _pageFor(_selected);
    final sidebar = AppSidebar(selected: _selected, onSelect: _select);

    if (context.isDesktop) {
      return Scaffold(
        backgroundColor: colors.bgCanvas,
        body: Row(
          children: [
            sidebar,
            Expanded(child: page),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: colors.bgCanvas,
      appBar: AppBar(
        backgroundColor: colors.bgSurface,
        surfaceTintColor: colors.bgSurface,
        foregroundColor: colors.textPrimary,
        title: Text(_selected.label),
        elevation: 0,
      ),
      drawer: Drawer(child: sidebar),
      body: page,
    );
  }
}
