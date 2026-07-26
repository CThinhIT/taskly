import '../entities/task.dart';
import '../repositories/task_repository.dart';

/// Deletes a task and returns the updated list.
class DeleteTask {
  const DeleteTask(this._repository);

  final TaskRepository _repository;

  Future<List<Task>> call(String id) => _repository.deleteTask(id);
}
