import '../entities/dashboard_stats.dart';

abstract interface class DashboardRepository {
  Future<DashboardStats> getStats();
}
