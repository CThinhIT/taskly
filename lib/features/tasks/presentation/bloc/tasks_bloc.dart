import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/task.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/toggle_task.dart';

part 'tasks_event.dart';
part 'tasks_state.dart';

class TasksBloc extends Bloc<TasksEvent, TasksState> {
  TasksBloc({
    required GetTasks getTasks,
    required ToggleTask toggleTask,
    required AddTask addTask,
    required DeleteTask deleteTask,
  })  : _getTasks = getTasks,
        _toggleTask = toggleTask,
        _addTask = addTask,
        _deleteTask = deleteTask,
        super(const TasksState()) {
    on<TasksLoaded>(_onLoaded);
    on<TaskToggled>(_onToggled);
    on<TaskAdded>(_onAdded);
    on<TaskDeleted>(_onDeleted);
  }

  final GetTasks _getTasks;
  final ToggleTask _toggleTask;
  final AddTask _addTask;
  final DeleteTask _deleteTask;

  Future<void> _onLoaded(TasksLoaded event, Emitter<TasksState> emit) async {
    emit(state.copyWith(status: TasksStatus.loading));
    try {
      final tasks = await _getTasks();
      emit(state.copyWith(status: TasksStatus.success, tasks: tasks));
    } catch (_) {
      emit(state.copyWith(status: TasksStatus.failure));
    }
  }

  Future<void> _onToggled(TaskToggled event, Emitter<TasksState> emit) async {
    final tasks = await _toggleTask(event.id);
    emit(state.copyWith(status: TasksStatus.success, tasks: tasks));
  }

  Future<void> _onAdded(TaskAdded event, Emitter<TasksState> emit) async {
    final tasks = await _addTask(
      title: event.title,
      section: event.section,
      priority: event.priority,
      time: event.time,
      tag: event.tag,
    );
    emit(state.copyWith(status: TasksStatus.success, tasks: tasks));
  }

  Future<void> _onDeleted(TaskDeleted event, Emitter<TasksState> emit) async {
    final tasks = await _deleteTask(event.id);
    emit(state.copyWith(status: TasksStatus.success, tasks: tasks));
  }
}
