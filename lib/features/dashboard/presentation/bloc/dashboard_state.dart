part of 'dashboard_bloc.dart';

enum DashboardStatus { initial, loading, success, failure }

class DashboardState extends Equatable {
  const DashboardState({this.status = DashboardStatus.initial, this.stats});

  final DashboardStatus status;
  final DashboardStats? stats;

  DashboardState copyWith({DashboardStatus? status, DashboardStats? stats}) {
    return DashboardState(
      status: status ?? this.status,
      stats: stats ?? this.stats,
    );
  }

  @override
  List<Object?> get props => [status, stats];
}
