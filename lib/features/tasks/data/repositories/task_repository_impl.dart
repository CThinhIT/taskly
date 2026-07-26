import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_datasource.dart';

class TaskRepositoryImpl implements TaskRepository {
  const TaskRepositoryImpl(this._dataSource);

  final TaskLocalDataSource _dataSource;

  @override
  Future<List<Task>> getTasks() => _dataSource.fetchTasks();

  @override
  Future<List<Task>> toggleTask(String id) => _dataSource.toggle(id);

  @override
  Future<List<Task>> addTask({
    required String title,
    required TaskSection section,
    required TaskPriority priority,
    String? time,
    String? tag,
  }) {
    return _dataSource.add(
      title: title,
      section: section,
      priority: priority,
      time: time,
      tag: tag,
    );
  }

  @override
  Future<List<Task>> deleteTask(String id) => _dataSource.delete(id);
}
