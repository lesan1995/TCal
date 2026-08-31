import 'package:calendar_core/calendar_core.dart';
import 'package:drift/drift.dart';

import 'event_repository.dart';
import 'local/tcal_database.dart';

final class DriftEventRepository implements EventRepository {
  DriftEventRepository(this._database);

  final TCalDatabase _database;

  @override
  Stream<List<CalendarEvent>> watchEvents() {
    final query = _database.select(_database.events)
      ..where((event) => event.deletedAtUtcMillis.isNull());
    return query.watch().map(
      (rows) => rows.map(_toDomain).toList(growable: false),
    );
  }

  @override
  Future<void> save(CalendarEvent event) async {
    event.validate();
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await _database.transaction(() async {
      await _database
          .into(_database.events)
          .insertOnConflictUpdate(
            EventsCompanion.insert(
              id: event.id,
              title: event.title,
              note: Value(event.note),
              color: Value(event.color),
              calendarType: event.calendarType.name,
              allDay: event.allDay,
              recurrenceFrequency: event.recurrence.frequency.name,
              createdAtUtcMillis: now,
              updatedAtUtcMillis: now,
              solarDateKey: Value(
                event.solarDate == null
                    ? null
                    : CivilDateKey.encode(event.solarDate!),
              ),
              lunarYear: Value(event.lunarDate?.year),
              lunarMonth: Value(event.lunarDate?.month),
              lunarDay: Value(event.lunarDate?.day),
              lunarIsLeapMonth: Value(event.lunarDate?.isLeapMonth),
            ),
          );
      await _requestNotificationReconcile(now, 'event_saved');
    });
  }

  @override
  Future<void> softDelete(String eventId) async {
    final now = DateTime.now().toUtc().millisecondsSinceEpoch;
    await _database.transaction(() async {
      await (_database.update(_database.events)
            ..where((event) => event.id.equals(eventId)))
          .write(EventsCompanion(deletedAtUtcMillis: Value(now)));
      await _requestNotificationReconcile(now, 'event_deleted');
    });
  }

  Future<void> _requestNotificationReconcile(int requestedAt, String reason) =>
      _database
          .into(_database.notificationReconcileOutbox)
          .insertOnConflictUpdate(
            NotificationReconcileOutboxCompanion.insert(
              id: 'notification_reconcile',
              reason: reason,
              requestedAtUtcMillis: requestedAt,
            ),
          );

  CalendarEvent _toDomain(Event row) {
    final type = CalendarType.values.byName(row.calendarType);
    return CalendarEvent(
      id: row.id,
      title: row.title,
      note: row.note,
      color: row.color,
      calendarType: type,
      allDay: row.allDay,
      solarDate: row.solarDateKey == null
          ? null
          : CivilDateKey.decode(row.solarDateKey!),
      lunarDate: row.lunarYear == null
          ? null
          : LunarDate(
              row.lunarYear!,
              row.lunarMonth!,
              row.lunarDay!,
              isLeapMonth: row.lunarIsLeapMonth!,
            ),
      recurrence: RecurrenceRule(
        calendarType: type,
        frequency: RecurrenceFrequency.values.byName(row.recurrenceFrequency),
      ),
    );
  }
}
