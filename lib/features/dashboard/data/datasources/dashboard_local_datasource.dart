import '../../domain/entities/dashboard_stats.dart';

abstract interface class DashboardLocalDataSource {
  Future<DashboardStats> fetchStats();
}

class InMemoryDashboardDataSource implements DashboardLocalDataSource {
  const InMemoryDashboardDataSource();

  @override
  Future<DashboardStats> fetchStats() async {
    return const DashboardStats(
      stats: [
        StatItem(
          type: StatType.tasks,
          label: 'Total tasks',
          value: '24',
          trend: '+12% this week',
        ),
        StatItem(
          type: StatType.inProgress,
          label: 'In progress',
          value: '8',
          trend: '3 due today',
        ),
        StatItem(
          type: StatType.overdue,
          label: 'Overdue',
          value: '2',
          trend: '-1 vs last week',
          trendPositive: false,
        ),
        StatItem(
          type: StatType.focus,
          label: 'Focus time',
          value: '6.2h',
          trend: '+0.8h today',
        ),
      ],
      weeklyProgress: 0.68,
      completedThisWeek: 17,
      remainingThisWeek: 8,
      activities: [
        ActivityItem(
          name: 'Sara Lee',
          action: 'completed "Onboarding flow"',
          time: '12m ago',
        ),
        ActivityItem(
          name: 'Mark Diaz',
          action: 'commented on "Q3 roadmap"',
          time: '48m ago',
        ),
        ActivityItem(
          name: 'Nina Patel',
          action: 'created "API integration"',
          time: '2h ago',
        ),
        ActivityItem(
          name: 'James Okafor',
          action: 'shipped "Auth service"',
          time: '5h ago',
        ),
      ],
    );
  }
}
