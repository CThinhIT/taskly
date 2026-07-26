part of 'calendar_bloc.dart';

enum CalendarStatus { initial, loading, success, failure }

class CalendarState extends Equatable {
  const CalendarState({
    this.status = CalendarStatus.initial,
    this.events = const [],
  });

  final CalendarStatus status;
  final List<CalendarEvent> events;

  List<CalendarEvent> eventsForDay(int dayIndex) =>
      events.where((e) => e.dayIndex == dayIndex).toList();

  CalendarState copyWith({
    CalendarStatus? status,
    List<CalendarEvent>? events,
  }) {
    return CalendarState(
      status: status ?? this.status,
      events: events ?? this.events,
    );
  }

  @override
  List<Object?> get props => [status, events];
}
