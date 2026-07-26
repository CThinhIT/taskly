part of 'calendar_bloc.dart';

sealed class CalendarBlocEvent extends Equatable {
  const CalendarBlocEvent();

  @override
  List<Object?> get props => [];
}

class CalendarLoaded extends CalendarBlocEvent {
  const CalendarLoaded();
}
