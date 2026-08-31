import 'package:calendar_core/calendar_core.dart';
import 'package:test/test.dart';

void main() {
  test('accepts a valid solar weekly recurrence', () {
    expect(
      () => const RecurrenceRule(
        calendarType: CalendarType.solar,
        frequency: RecurrenceFrequency.weekly,
        weekdays: {DateTime.monday, DateTime.friday},
      ).validate(),
      returnsNormally,
    );
  });

  test('rejects unsupported lunar rules', () {
    expect(
      () => const RecurrenceRule(
        calendarType: CalendarType.lunar,
        frequency: RecurrenceFrequency.monthly,
      ).validate(),
      throwsArgumentError,
    );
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
