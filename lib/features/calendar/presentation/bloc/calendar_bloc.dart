import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/calendar_event.dart';
import '../../domain/usecases/get_events.dart';

part 'calendar_event_bloc.dart';
part 'calendar_state.dart';

class CalendarBloc extends Bloc<CalendarBlocEvent, CalendarState> {
  CalendarBloc({required GetEvents getEvents})
      : _getEvents = getEvents,
        super(const CalendarState()) {
    on<CalendarLoaded>(_onLoaded);
  }

  final GetEvents _getEvents;

  Future<void> _onLoaded(
    CalendarLoaded event,
    Emitter<CalendarState> emit,
  ) async {
    emit(state.copyWith(status: CalendarStatus.loading));
    try {
      final events = await _getEvents();
      emit(state.copyWith(status: CalendarStatus.success, events: events));
    } catch (_) {
      emit(state.copyWith(status: CalendarStatus.failure));
    }
  }
}
