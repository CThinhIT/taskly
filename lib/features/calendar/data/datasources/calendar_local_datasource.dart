import '../../domain/entities/calendar_event.dart';

abstract interface class CalendarLocalDataSource {
  Future<List<CalendarEvent>> fetchEvents();
}

class InMemoryCalendarDataSource implements CalendarLocalDataSource {
  const InMemoryCalendarDataSource();

  @override
  Future<List<CalendarEvent>> fetchEvents() async => const [
        CalendarEvent(
          id: 'e1',
          title: 'Standup',
          dayIndex: 0,
          time: '9:00 AM',
          category: EventCategory.work,
        ),
        CalendarEvent(
          id: 'e2',
          title: 'Design review',
          dayIndex: 0,
          time: '11:00 AM',
          category: EventCategory.focus,
        ),
        CalendarEvent(
          id: 'e3',
          title: '1:1 with Sara',
          dayIndex: 1,
          time: '10:30 AM',
          category: EventCategory.personal,
        ),
        CalendarEvent(
          id: 'e4',
          title: 'Roadmap sync',
          dayIndex: 2,
          time: '2:00 PM',
          category: EventCategory.work,
        ),
        CalendarEvent(
          id: 'e5',
          title: 'Deep work block',
          dayIndex: 2,
          time: '3:30 PM',
          category: EventCategory.focus,
        ),
        CalendarEvent(
          id: 'e6',
          title: 'Gym session',
          dayIndex: 3,
          time: '6:00 PM',
          category: EventCategory.health,
        ),
        CalendarEvent(
          id: 'e7',
          title: 'Course: Rust basics',
          dayIndex: 4,
          time: '8:00 PM',
          category: EventCategory.learning,
        ),
        CalendarEvent(
          id: 'e8',
          title: 'Client demo',
          dayIndex: 4,
          time: '1:00 PM',
          category: EventCategory.work,
        ),
        CalendarEvent(
          id: 'e9',
          title: 'Weekly review',
          dayIndex: 5,
          time: '4:00 PM',
          category: EventCategory.focus,
        ),
        CalendarEvent(
          id: 'e10',
          title: 'Family brunch',
          dayIndex: 6,
          time: '11:00 AM',
          category: EventCategory.personal,
        ),
      ];
}
