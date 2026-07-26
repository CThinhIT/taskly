import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/dashboard_stats.dart';
import '../../domain/usecases/get_dashboard.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc({required GetDashboard getDashboard})
      : _getDashboard = getDashboard,
        super(const DashboardState()) {
    on<DashboardLoaded>(_onLoaded);
  }

  final GetDashboard _getDashboard;

  Future<void> _onLoaded(
    DashboardLoaded event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(status: DashboardStatus.loading));
    try {
      final stats = await _getDashboard();
      emit(state.copyWith(status: DashboardStatus.success, stats: stats));
    } catch (_) {
      emit(state.copyWith(status: DashboardStatus.failure));
    }
  }
}
