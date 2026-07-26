import '../entities/task.dart';
import '../repositories/task_repository.dart';

/// Toggles a task's completion and returns the updated list.
class ToggleTask {
  const ToggleTask(this._repository);

  final TaskRepository _repository;

  Future<List<Task>> call(String id) => _repository.toggleTask(id);
}
