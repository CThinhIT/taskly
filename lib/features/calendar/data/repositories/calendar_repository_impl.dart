import '../../domain/entities/calendar_event.dart';
import '../../domain/repositories/calendar_repository.dart';
import '../datasources/calendar_local_datasource.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  const CalendarRepositoryImpl(this._dataSource);

  final CalendarLocalDataSource _dataSource;

  @override
  Future<List<CalendarEvent>> getEvents() => _dataSource.fetchEvents();
}
