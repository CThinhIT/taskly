part of 'tasks_bloc.dart';

enum TasksStatus { initial, loading, success, failure }

class TasksState extends Equatable {
  const TasksState({
    this.status = TasksStatus.initial,
    this.tasks = const [],
  });

  final TasksStatus status;
  final List<Task> tasks;

  int get completedCount => tasks.where((t) => t.done).length;
  int get totalCount => tasks.length;

  List<Task> bySection(TaskSection section) =>
      tasks.where((t) => t.section == section).toList();

  TasksState copyWith({TasksStatus? status, List<Task>? tasks}) {
    return TasksState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
    );
  }

  @override
  List<Object?> get props => [status, tasks];
}
