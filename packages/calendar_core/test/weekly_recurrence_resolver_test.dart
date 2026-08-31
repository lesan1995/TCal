import 'package:calendar_core/calendar_core.dart';
import 'package:test/test.dart';

void main() {
  test('resolves multiple weekdays without dates before the anchor', () {
    final occurrences = WeeklyRecurrenceResolver.occurrences(
      start: const CivilDate(2024, 1, 3), // Wednesday
      rule: const RecurrenceRule(
        calendarType: CalendarType.solar,
        frequency: RecurrenceFrequency.weekly,
        weekdays: {DateTime.monday, DateTime.wednesday, DateTime.friday},
      ),
      from: const CivilDate(2024, 1, 1),
      to: const CivilDate(2024, 1, 14),
    ).toList();

    expect(occurrences, [
      const CivilDate(2024, 1, 3),
      const CivilDate(2024, 1, 5),
      const CivilDate(2024, 1, 8),
      const CivilDate(2024, 1, 10),
      const CivilDate(2024, 1, 12),
    ]);
  });

  test('honors intervalWeeks', () {
    final occurrences = WeeklyRecurrenceResolver.occurrences(
      start: const CivilDate(2024, 1, 1),
      rule: const RecurrenceRule(
        calendarType: CalendarType.solar,
        frequency: RecurrenceFrequency.weekly,
        interval: 2,
        weekdays: {DateTime.monday},
      ),
      from: const CivilDate(2024, 1, 1),
      to: const CivilDate(2024, 2, 1),
    ).toList();
    expect(occurrences, [
      const CivilDate(2024, 1, 1),
      const CivilDate(2024, 1, 15),
      const CivilDate(2024, 1, 29),
    ]);
  });
}
