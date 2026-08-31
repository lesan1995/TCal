import 'package:calendar_core/calendar_core.dart';

abstract interface class EventRepository {
  Stream<List<CalendarEvent>> watchEvents();

  Future<void> save(CalendarEvent event);

  Future<void> softDelete(String eventId);
}

final class InMemoryEventRepository implements EventRepository {
  InMemoryEventRepository([Iterable<CalendarEvent> initialEvents = const []])
    : _events = {for (final event in initialEvents) event.id: event};

  final Map<String, CalendarEvent> _events;

  @override
  Future<void> save(CalendarEvent event) async {
    event.validate();
    _events[event.id] = event;
  }

  @override
  Future<void> softDelete(String eventId) async {
    _events.remove(eventId);
  }

  @override
  Stream<List<CalendarEvent>> watchEvents() async* {
    yield List.unmodifiable(_events.values);
  }
}
