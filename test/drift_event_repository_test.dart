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
      note: 'Ghi chú',
      color: '#006C4F',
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
    expect(saved.single.note, event.note);
    expect(saved.single.color, event.color);
    expect(saved.single.solarDate, event.solarDate);
    final outboxAfterSave = await database
        .select(database.notificationReconcileOutbox)
        .getSingle();
    expect(outboxAfterSave.reason, 'event_saved');

    await repository.softDelete(event.id);
    expect(await repository.watchEvents().first, isEmpty);
    final outboxAfterDelete = await database
        .select(database.notificationReconcileOutbox)
        .getSingle();
    expect(outboxAfterDelete.reason, 'event_deleted');
    await database.close();
  });

  test(
    'Drift repository persists a lunar source date without solar source date',
    () async {
      final database = TCalDatabase(NativeDatabase.memory());
      final repository = DriftEventRepository(database);
      const event = CalendarEvent(
        id: 'lunar-event',
        title: 'Ngày âm',
        calendarType: CalendarType.lunar,
        allDay: true,
        lunarDate: LunarDate(2026, 8, 15),
        recurrence: RecurrenceRule(
          calendarType: CalendarType.lunar,
          frequency: RecurrenceFrequency.yearly,
        ),
      );
      await repository.save(event);
      final saved = await repository.watchEvents().first;
      expect(saved.single.lunarDate, event.lunarDate);
      expect(saved.single.solarDate, isNull);
      await database.close();
    },
  );
}
