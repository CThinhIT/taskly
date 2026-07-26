import '../entities/dashboard_stats.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboard {
  const GetDashboard(this._repository);

  final DashboardRepository _repository;

  Future<DashboardStats> call() => _repository.getStats();
}
