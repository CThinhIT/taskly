import '../../domain/entities/task.dart';

/// Data-layer representation of [Task] with (de)serialization. Extends the
/// entity so it can be used directly by the domain without mapping.
class TaskModel extends Task {
  const TaskModel({
    required super.id,
    required super.title,
    super.done,
    super.priority,
    super.section,
    super.time,
    super.tag,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as String,
      title: json['title'] as String,
      done: json['done'] as bool? ?? false,
      priority: TaskPriority.values.byName(
        json['priority'] as String? ?? 'medium',
      ),
      section: TaskSection.values.byName(
        json['section'] as String? ?? 'morning',
      ),
      time: json['time'] as String?,
      tag: json['tag'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'done': done,
        'priority': priority.name,
        'section': section.name,
        'time': time,
        'tag': tag,
      };
}
