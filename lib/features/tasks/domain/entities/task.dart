import 'package:equatable/equatable.dart';

/// Priority level of a task, used for the leading color rail and tags.
enum TaskPriority { high, medium, low }

/// Time-of-day grouping used on the "Today" screen.
enum TaskSection { morning, afternoon, evening }

/// Core task entity. Pure domain model — no framework or data dependencies.
class Task extends Equatable {
  const Task({
    required this.id,
    required this.title,
    this.done = false,
    this.priority = TaskPriority.medium,
    this.section = TaskSection.morning,
    this.time,
    this.tag,
  });

  final String id;
  final String title;
  final bool done;
  final TaskPriority priority;
  final TaskSection section;

  /// Human-readable scheduled time, e.g. "9:00 AM".
  final String? time;

  /// Optional label such as a list name ("Work").
  final String? tag;

  Task copyWith({bool? done}) {
    return Task(
      id: id,
      title: title,
      done: done ?? this.done,
      priority: priority,
      section: section,
      time: time,
      tag: tag,
    );
  }

  @override
  List<Object?> get props => [id, title, done, priority, section, time, tag];
}
