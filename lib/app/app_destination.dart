import 'package:flutter/material.dart';

/// Primary navigation targets shown in the sidebar. The first four are the
/// screens built from the design; the rest are placeholders that keep the
/// sidebar faithful to the design and are ready to be wired up later.
enum AppDestination {
  dashboard('Dashboard', Icons.dashboard_outlined),
  today('Today', Icons.wb_sunny_outlined, badge: '8'),
  upcoming('Upcoming', Icons.calendar_today_outlined),
  projects('Projects', Icons.folder_outlined, badge: '4'),
  messages('Messages', Icons.chat_bubble_outline, badge: '3'),
  reports('Reports', Icons.bar_chart_outlined),
  settings('Settings', Icons.settings_outlined),
  help('Help & Support', Icons.help_outline);

  const AppDestination(this.label, this.icon, {this.badge});

  final String label;
  final IconData icon;
  final String? badge;

  /// Destinations rendered in the main nav block.
  static const List<AppDestination> primary = [
    dashboard,
    today,
    upcoming,
    projects,
    messages,
    reports,
  ];

  /// Destinations rendered at the bottom of the sidebar.
  static const List<AppDestination> footer = [settings, help];
}

/// A user-defined list ("MY LISTS" section) with its accent dot color.
class TaskList {
  const TaskList(this.name, this.color);

  final String name;
  final Color color;
}
