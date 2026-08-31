import 'civil_date.dart';
import 'recurrence.dart';

final class WeeklyRecurrenceResolver {
  const WeeklyRecurrenceResolver._();

  static Iterable<CivilDate> occurrences({
    required CivilDate start,
    required RecurrenceRule rule,
    required CivilDate from,
    required CivilDate to,
  }) sync* {
    if (rule.calendarType != CalendarType.solar ||
        rule.frequency != RecurrenceFrequency.weekly) {
      throw ArgumentError('Weekly resolver accepts solar weekly rules only.');
    }
    rule.validate();
    final anchor = DateTime.utc(start.year, start.month, start.day);
    final firstWeekMonday = anchor.subtract(
      Duration(days: anchor.weekday - DateTime.monday),
    );
    var validCount = 0;

    for (var week = 0; ; week += rule.interval) {
      final weekStart = firstWeekMonday.add(Duration(days: week * 7));
      if (weekStart.year > CivilDate.maxYear) return;
      for (final weekday in rule.weekdays.toList()..sort()) {
        final value = weekStart.add(Duration(days: weekday - DateTime.monday));
        if (value.year < CivilDate.minYear || value.year > CivilDate.maxYear)
          continue;
        final date = CivilDate.checked(value.year, value.month, value.day);
        if (date.compareTo(start) < 0) continue;
        validCount++;
        if (rule.afterCount != null && validCount > rule.afterCount!) return;
        if (rule.until != null && date.compareTo(rule.until!) > 0) return;
        if (date.compareTo(to) > 0) return;
        if (date.compareTo(from) >= 0) yield date;
      }
    }
  }
}
