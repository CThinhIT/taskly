import '../entities/task.dart';

/// Contract the domain layer depends on. Implemented in the data layer.
///
/// Every mutating method returns the full updated list so the presentation
/// layer has a single source of truth. Implementations assign the task id
/// (an in-memory counter today, a Firestore document id later).
abstract interface class TaskRepository {
  Future<List<Task>> getTasks();

  /// Toggles the done state of a task and returns the updated list.
  Future<List<Task>> toggleTask(String id);

  /// Creates a task and returns the updated list.
  Future<List<Task>> addTask({
    required String title,
    required TaskSection section,
    required TaskPriority priority,
    String? time,
    String? tag,
  });

  /// Removes a task and returns the updated list.
  Future<List<Task>> deleteTask(String id);
}
