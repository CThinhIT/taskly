import '../entities/task.dart';
import '../repositories/task_repository.dart';

/// Creates a new task and returns the updated list.
class AddTask {
  const AddTask(this._repository);

  final TaskRepository _repository;

  Future<List<Task>> call({
    required String title,
    required TaskSection section,
    required TaskPriority priority,
    String? time,
    String? tag,
  }) {
    return _repository.addTask(
      title: title,
      section: section,
      priority: priority,
      time: time,
      tag: tag,
    );
  }
}
