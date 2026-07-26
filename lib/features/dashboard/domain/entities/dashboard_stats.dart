import 'package:equatable/equatable.dart';

/// Kinds of headline metrics on the dashboard. Kept framework-free; the
/// presentation layer maps each type to an icon and color.
enum StatType { tasks, inProgress, overdue, focus }

class StatItem extends Equatable {
  const StatItem({
    required this.type,
    required this.label,
    required this.value,
    this.trend,
    this.trendPositive = true,
  });

  final StatType type;
  final String label;
  final String value;
  final String? trend;
  final bool trendPositive;

  @override
  List<Object?> get props => [type, label, value, trend, trendPositive];
}

class ActivityItem extends Equatable {
  const ActivityItem({
    required this.name,
    required this.action,
    required this.time,
  });

  final String name;
  final String action;
  final String time;

  @override
  List<Object?> get props => [name, action, time];
}

class DashboardStats extends Equatable {
  const DashboardStats({
    required this.stats,
    required this.weeklyProgress,
    required this.completedThisWeek,
    required this.remainingThisWeek,
    required this.activities,
  });

  final List<StatItem> stats;

  /// 0..1 completion ratio for the weekly donut.
  final double weeklyProgress;
  final int completedThisWeek;
  final int remainingThisWeek;
  final List<ActivityItem> activities;

  @override
  List<Object?> get props =>
      [stats, weeklyProgress, completedThisWeek, remainingThisWeek, activities];
}
