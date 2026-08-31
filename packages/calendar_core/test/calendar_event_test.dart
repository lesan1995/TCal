import 'package:calendar_core/calendar_core.dart';
import 'package:test/test.dart';

void main() {
  const solarRule = RecurrenceRule(
    calendarType: CalendarType.solar,
    frequency: RecurrenceFrequency.none,
  );

  test('accepts an event with exactly one matching source date', () {
    expect(
      () => const CalendarEvent(
        id: 'solar-event',
        title: 'Họp',
        calendarType: CalendarType.solar,
        allDay: true,
        solarDate: CivilDate(2026, 8, 31),
        recurrence: solarRule,
      ).validate(),
      returnsNormally,
    );
  });

  test('rejects a solar event that also stores a lunar source date', () {
    expect(
      () => const CalendarEvent(
        id: 'invalid-event',
        title: 'Không hợp lệ',
        calendarType: CalendarType.solar,
        allDay: true,
        solarDate: CivilDate(2026, 8, 31),
        lunarDate: LunarDate(2026, 7, 19),
        recurrence: solarRule,
      ).validate(),
      throwsArgumentError,
    );
  });
}
