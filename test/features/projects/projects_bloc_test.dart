import 'package:app_todo/features/projects/data/datasources/projects_local_datasource.dart';
import 'package:app_todo/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:app_todo/features/projects/domain/usecases/get_board.dart';
import 'package:app_todo/features/projects/presentation/bloc/projects_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  ProjectsBloc buildBloc() {
    const repo = ProjectsRepositoryImpl(InMemoryProjectsDataSource());
    return ProjectsBloc(getBoard: GetBoard(repo));
  }

  test('loads the board with all columns', () async {
    final bloc = buildBloc();
    bloc.add(const ProjectsLoaded());
    final state = await bloc.stream
        .firstWhere((s) => s.status == ProjectsStatus.success);
    expect(state.columns.map((c) => c.title), [
      'Backlog',
      'To Do',
      'In Progress',
      'In Review',
      'Done',
    ]);
    expect(state.columns.every((c) => c.cards.isNotEmpty), isTrue);
    await bloc.close();
  });
}
