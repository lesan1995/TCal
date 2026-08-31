import 'civil_date.dart';
import 'lunar_calendar_converter.dart';
import 'lunar_date.dart';
import 'recurrence.dart';

final class LunarRecurrenceResolver {
  const LunarRecurrenceResolver._();

  static Iterable<CivilDate> occurrences({
    required LunarDate start,
    required RecurrenceRule rule,
    required CivilDate from,
    required CivilDate to,
    required LunarCalendarConverter converter,
  }) sync* {
    if (rule.calendarType != CalendarType.lunar ||
        (rule.frequency != RecurrenceFrequency.none && rule.frequency != RecurrenceFrequency.yearly)) {
      throw ArgumentError('Lunar resolver accepts lunar none/yearly rules only.');
    }
    rule.validate();
    final years = rule.frequency == RecurrenceFrequency.none ? [start.year] : Iterable<int>.generate(CivilDate.maxYear - start.year + 2, (i) => start.year + i);
    var validCount = 0;
    for (final lunarYear in years) {
      for (final isLeapMonth in _monthKinds(start, rule)) {
        CivilDate occurrence;
        try {
          occurrence = converter.lunarToSolar(LunarDate(lunarYear, start.month, start.day, isLeapMonth: isLeapMonth));
        } on ArgumentError {
          continue;
        }
        if (occurrence.compareTo(to) > 0) return;
        validCount++;
        if (rule.afterCount != null && validCount > rule.afterCount!) return;
        if (rule.until != null && occurrence.compareTo(rule.until!) > 0) return;
        if (occurrence.compareTo(from) >= 0) yield occurrence;
      }
    }
  }

  static Iterable<bool> _monthKinds(LunarDate start, RecurrenceRule rule) => switch (rule.frequency) {
        RecurrenceFrequency.none => [start.isLeapMonth],
        _ => switch (rule.lunarLeapMonthPolicy) {
            LunarLeapMonthPolicy.regular => const [false],
            LunarLeapMonthPolicy.leap => const [true],
            LunarLeapMonthPolicy.both => const [false, true],
          },
      };
}
