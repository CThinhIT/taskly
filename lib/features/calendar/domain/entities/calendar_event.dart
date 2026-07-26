import 'package:equatable/equatable.dart';

/// Category drives the event's color; mapped to a real color in presentation.
enum EventCategory { work, personal, learning, health, focus }

class CalendarEvent extends Equatable {
  const CalendarEvent({
    required this.id,
    required this.title,
    required this.dayIndex,
    required this.time,
    required this.category,
  });

  final String id;
  final String title;

  /// 0 = first day of the displayed week.
  final int dayIndex;
  final String time;
  final EventCategory category;

  @override
  List<Object?> get props => [id, title, dayIndex, time, category];
}
