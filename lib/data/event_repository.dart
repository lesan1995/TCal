import 'dart:async';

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
  final _changes = StreamController<List<CalendarEvent>>.broadcast();

  @override
  Future<void> save(CalendarEvent event) async {
    event.validate();
    _events[event.id] = event;
    _changes.add(List.unmodifiable(_events.values));
  }

  @override
  Future<void> softDelete(String eventId) async {
    _events.remove(eventId);
    _changes.add(List.unmodifiable(_events.values));
  }

  @override
  Stream<List<CalendarEvent>> watchEvents() => Stream.multi((controller) {
    controller.add(List.unmodifiable(_events.values));
    final subscription = _changes.stream.listen(controller.add);
    controller.onCancel = subscription.cancel;
  });
}
