import 'package:calendar_core/calendar_core.dart';
import 'package:test/test.dart';

void main() {
  const converter = VietnameseLunarCalendarConverter();

  test('both leap-month policy emits regular and leap occurrences when available', () {
    final occurrences = LunarRecurrenceResolver.occurrences(
      start: const LunarDate(2025, 6, 17),
      rule: const RecurrenceRule(
        calendarType: CalendarType.lunar,
        frequency: RecurrenceFrequency.yearly,
        lunarLeapMonthPolicy: LunarLeapMonthPolicy.both,
      ),
      from: const CivilDate(2025, 1, 1),
      to: const CivilDate(2025, 12, 31),
      converter: converter,
    ).toList();
    expect(occurrences, hasLength(2));
    expect(occurrences.toSet(), hasLength(2));
  });

  test('lunar yearly recurrence has fixed interval one', () {
    expect(
      () => const RecurrenceRule(
        calendarType: CalendarType.lunar,
        frequency: RecurrenceFrequency.yearly,
        interval: 2,
      ).validate(),
      throwsArgumentError,
    );
  });
}
