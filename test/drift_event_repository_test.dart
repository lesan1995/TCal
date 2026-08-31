import 'package:calendar_core/calendar_core.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tcal/data/drift_event_repository.dart';
import 'package:tcal/data/local/tcal_database.dart';

void main() {
  test('Drift repository persists and soft-deletes a solar event', () async {
    final database = TCalDatabase(NativeDatabase.memory());
    final repository = DriftEventRepository(database);
    const event = CalendarEvent(
      id: 'database-event',
      title: 'Sự kiện đã lưu',
      calendarType: CalendarType.solar,
      allDay: true,
      solarDate: CivilDate(2026, 9, 1),
      recurrence: RecurrenceRule(
        calendarType: CalendarType.solar,
        frequency: RecurrenceFrequency.none,
      ),
    );

    await repository.save(event);
    final saved = await repository.watchEvents().first;
    expect(saved, hasLength(1));
    expect(saved.single.id, event.id);
    expect(saved.single.title, event.title);
    expect(saved.single.solarDate, event.solarDate);

    await repository.softDelete(event.id);
    expect(await repository.watchEvents().first, isEmpty);
    await database.close();
  });
}
