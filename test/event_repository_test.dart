import 'package:calendar_core/calendar_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tcal/data/event_repository.dart';

void main() {
  const event = CalendarEvent(
    id: 'event-1',
    title: 'Họp nhóm',
    calendarType: CalendarType.solar,
    allDay: true,
    solarDate: CivilDate(2026, 9, 1),
    recurrence: RecurrenceRule(
      calendarType: CalendarType.solar,
      frequency: RecurrenceFrequency.none,
    ),
  );

  test('in-memory repository validates and returns saved events', () async {
    final repository = InMemoryEventRepository();
    await repository.save(event);
    expect(await repository.watchEvents().first, [event]);
  });
}
