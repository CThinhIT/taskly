import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/board_column.dart';
import '../../domain/usecases/get_board.dart';

part 'projects_event.dart';
part 'projects_state.dart';

class ProjectsBloc extends Bloc<ProjectsEvent, ProjectsState> {
  ProjectsBloc({required GetBoard getBoard})
      : _getBoard = getBoard,
        super(const ProjectsState()) {
    on<ProjectsLoaded>(_onLoaded);
  }

  final GetBoard _getBoard;

  Future<void> _onLoaded(
    ProjectsLoaded event,
    Emitter<ProjectsState> emit,
  ) async {
    emit(state.copyWith(status: ProjectsStatus.loading));
    try {
      final columns = await _getBoard();
      emit(state.copyWith(status: ProjectsStatus.success, columns: columns));
    } catch (_) {
      emit(state.copyWith(status: ProjectsStatus.failure));
    }
  }
}
