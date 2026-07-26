import '../entities/calendar_event.dart';

abstract interface class CalendarRepository {
  Future<List<CalendarEvent>> getEvents();
}
