import 'package:calendar_core/calendar_core.dart';
import 'package:test/test.dart';

void main() {
  const windowStart = CivilDate(2024, 1, 1);
  const windowEnd = CivilDate(2024, 12, 31);

  test('monthly day 31 omits short months and continues', () {
    final occurrences = SolarRecurrenceResolver.occurrences(
      start: const CivilDate(2024, 1, 31),
      rule: const RecurrenceRule(
        calendarType: CalendarType.solar,
        frequency: RecurrenceFrequency.monthly,
      ),
      from: windowStart,
      to: windowEnd,
    ).toList();
    expect(occurrences, contains(const CivilDate(2024, 3, 31)));
    expect(occurrences, isNot(contains(const CivilDate(2024, 2, 29))));
  });

  test('afterCount counts only valid base occurrences', () {
    final occurrences = SolarRecurrenceResolver.occurrences(
      start: const CivilDate(2024, 1, 31),
      rule: const RecurrenceRule(
        calendarType: CalendarType.solar,
        frequency: RecurrenceFrequency.monthly,
        afterCount: 2,
      ),
      from: windowStart,
      to: windowEnd,
    ).toList();
    expect(occurrences, [
      const CivilDate(2024, 1, 31),
      const CivilDate(2024, 3, 31),
    ]);
  });

  test('yearly February 29 skips non-leap years', () {
    final occurrences = SolarRecurrenceResolver.occurrences(
      start: const CivilDate(2024, 2, 29),
      rule: const RecurrenceRule(
        calendarType: CalendarType.solar,
        frequency: RecurrenceFrequency.yearly,
      ),
      from: const CivilDate(2024, 1, 1),
      to: const CivilDate(2030, 12, 31),
    ).toList();
    expect(occurrences, [
      const CivilDate(2024, 2, 29),
      const CivilDate(2028, 2, 29),
    ]);
  });
}
