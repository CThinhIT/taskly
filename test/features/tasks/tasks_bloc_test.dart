import 'package:app_todo/features/tasks/data/datasources/task_local_datasource.dart';
import 'package:app_todo/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:app_todo/features/tasks/domain/entities/task.dart';
import 'package:app_todo/features/tasks/domain/usecases/add_task.dart';
import 'package:app_todo/features/tasks/domain/usecases/delete_task.dart';
import 'package:app_todo/features/tasks/domain/usecases/get_tasks.dart';
import 'package:app_todo/features/tasks/domain/usecases/toggle_task.dart';
import 'package:app_todo/features/tasks/presentation/bloc/tasks_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TasksBloc buildBloc() {
    final repo = TaskRepositoryImpl(InMemoryTaskDataSource());
    return TasksBloc(
      getTasks: GetTasks(repo),
      toggleTask: ToggleTask(repo),
      addTask: AddTask(repo),
      deleteTask: DeleteTask(repo),
    );
  }

  Future<TasksState> nextSuccess(TasksBloc bloc) {
    return bloc.stream.firstWhere((s) => s.status == TasksStatus.success);
  }

  test('loads seeded tasks', () async {
    final bloc = buildBloc();
    bloc.add(const TasksLoaded());
    final state = await nextSuccess(bloc);
    expect(state.tasks, isNotEmpty);
    await bloc.close();
  });

  test('adds a task to the list', () async {
    final bloc = buildBloc();
    bloc.add(const TasksLoaded());
    final loaded = await nextSuccess(bloc);
    final before = loaded.totalCount;

    bloc.add(
      const TaskAdded(
        title: 'Write integration test',
        section: TaskSection.afternoon,
        priority: TaskPriority.high,
        time: '2:00 PM',
        tag: 'Work',
      ),
    );
    final after = await bloc.stream.firstWhere((s) => s.totalCount > before);
    expect(after.totalCount, before + 1);
    expect(
      after.tasks.any((t) => t.title == 'Write integration test'),
      isTrue,
    );
    await bloc.close();
  });

  test('toggles and deletes a task', () async {
    final bloc = buildBloc();
    bloc.add(const TasksLoaded());
    final loaded = await nextSuccess(bloc);
    final target = loaded.tasks.first;

    bloc.add(TaskToggled(target.id));
    final toggled =
        await bloc.stream.firstWhere((s) => s.tasks.first.done != target.done);
    expect(toggled.tasks.first.done, !target.done);

    final countBefore = toggled.totalCount;
    bloc.add(TaskDeleted(target.id));
    final deleted =
        await bloc.stream.firstWhere((s) => s.totalCount < countBefore);
    expect(deleted.tasks.any((t) => t.id == target.id), isFalse);
    await bloc.close();
  });
}
