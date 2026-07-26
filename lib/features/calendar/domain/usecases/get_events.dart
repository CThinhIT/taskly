import '../entities/calendar_event.dart';
import '../repositories/calendar_repository.dart';

class GetEvents {
  const GetEvents(this._repository);

  final CalendarRepository _repository;

  Future<List<CalendarEvent>> call() => _repository.getEvents();
}
