part of 'tasks_bloc.dart';

sealed class TasksEvent extends Equatable {
  const TasksEvent();

  @override
  List<Object?> get props => [];
}

/// Requests the initial (or refreshed) task list.
class TasksLoaded extends TasksEvent {
  const TasksLoaded();
}

/// Toggles the done state of the task with [id].
class TaskToggled extends TasksEvent {
  const TaskToggled(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

/// Creates a new task.
class TaskAdded extends TasksEvent {
  const TaskAdded({
    required this.title,
    required this.section,
    required this.priority,
    this.time,
    this.tag,
  });

  final String title;
  final TaskSection section;
  final TaskPriority priority;
  final String? time;
  final String? tag;

  @override
  List<Object?> get props => [title, section, priority, time, tag];
}

/// Deletes the task with [id].
class TaskDeleted extends TasksEvent {
  const TaskDeleted(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}
