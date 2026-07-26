import '../../domain/entities/task.dart';
import '../models/task_model.dart';

/// Local data source. Currently backed by an in-memory seed so the UI is
/// fully functional; swap for a real API/DB implementation without touching
/// the repository or domain layers.
abstract interface class TaskLocalDataSource {
  Future<List<TaskModel>> fetchTasks();
  Future<List<TaskModel>> toggle(String id);
  Future<List<TaskModel>> add({
    required String title,
    required TaskSection section,
    required TaskPriority priority,
    String? time,
    String? tag,
  });
  Future<List<TaskModel>> delete(String id);
}

class InMemoryTaskDataSource implements TaskLocalDataSource {
  InMemoryTaskDataSource() : _tasks = List.of(_seed);

  final List<TaskModel> _tasks;

  /// Local id generator; a real backend (Firestore) assigns ids instead.
  int _counter = 100;

  static final List<TaskModel> _seed = [
    const TaskModel(
      id: '1',
      title: 'Review Q3 product roadmap draft',
      section: TaskSection.morning,
      priority: TaskPriority.high,
      time: '9:00 AM',
      tag: 'Work',
    ),
    const TaskModel(
      id: '2',
      title: 'Sync with design team on Tasker redesign',
      section: TaskSection.morning,
      priority: TaskPriority.medium,
      time: '10:30 AM',
      tag: 'Work',
      done: true,
    ),
    const TaskModel(
      id: '3',
      title: 'Prepare investor deck section 4',
      section: TaskSection.morning,
      priority: TaskPriority.high,
      time: '11:15 AM',
      tag: 'Work',
    ),
    const TaskModel(
      id: '4',
      title: 'Reply to compliance email thread',
      section: TaskSection.afternoon,
      priority: TaskPriority.medium,
      time: '1:00 PM',
      tag: 'Work',
    ),
    const TaskModel(
      id: '5',
      title: 'Ship dashboard metrics to staging',
      section: TaskSection.afternoon,
      priority: TaskPriority.high,
      time: '3:30 PM',
      tag: 'Work',
    ),
    const TaskModel(
      id: '6',
      title: '30-min gym: mobility + core',
      section: TaskSection.evening,
      priority: TaskPriority.low,
      time: '6:00 PM',
      tag: 'Health',
    ),
    const TaskModel(
      id: '7',
      title: 'Read 20 pages of "Deep Work"',
      section: TaskSection.evening,
      priority: TaskPriority.low,
      time: '9:00 PM',
      tag: 'Learning',
    ),
  ];

  @override
  Future<List<TaskModel>> fetchTasks() async => List.of(_tasks);

  @override
  Future<List<TaskModel>> toggle(String id) async {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final current = _tasks[index];
      _tasks[index] = TaskModel(
        id: current.id,
        title: current.title,
        done: !current.done,
        priority: current.priority,
        section: current.section,
        time: current.time,
        tag: current.tag,
      );
    }
    return List.of(_tasks);
  }

  @override
  Future<List<TaskModel>> add({
    required String title,
    required TaskSection section,
    required TaskPriority priority,
    String? time,
    String? tag,
  }) async {
    _tasks.add(
      TaskModel(
        id: 'task-${_counter++}',
        title: title,
        section: section,
        priority: priority,
        time: time,
        tag: tag,
      ),
    );
    return List.of(_tasks);
  }

  @override
  Future<List<TaskModel>> delete(String id) async {
    _tasks.removeWhere((t) => t.id == id);
    return List.of(_tasks);
  }
}
