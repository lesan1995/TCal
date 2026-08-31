import 'civil_date.dart';
import 'recurrence.dart';

final class SolarRecurrenceResolver {
  const SolarRecurrenceResolver._();

  static Iterable<CivilDate> occurrences({
    required CivilDate start,
    required RecurrenceRule rule,
    required CivilDate from,
    required CivilDate to,
  }) sync* {
    if (rule.calendarType != CalendarType.solar) {
      throw ArgumentError(
        'Solar recurrence resolver accepts solar rules only.',
      );
    }
    rule.validate();
    if (from.compareTo(to) > 0) return;

    if (rule.frequency == RecurrenceFrequency.none) {
      if (_inRange(start, from, to)) yield start;
      return;
    }

    var validCount = 0;
    for (var index = 0; ; index++) {
      if (rule.frequency == RecurrenceFrequency.yearly &&
          start.year + index * rule.interval > CivilDate.maxYear)
        return;
      if (rule.frequency == RecurrenceFrequency.monthly &&
          start.year * 12 + start.month - 1 + index * rule.interval >=
              (CivilDate.maxYear + 1) * 12)
        return;
      final candidate = switch (rule.frequency) {
        RecurrenceFrequency.yearly => _yearly(start, index * rule.interval),
        RecurrenceFrequency.monthly => _monthly(start, index * rule.interval),
        _ => throw UnsupportedError(
          'Weekly resolution is implemented separately.',
        ),
      };
      if (candidate == null) continue;
      validCount++;
      if (rule.afterCount != null && validCount > rule.afterCount!) return;
      if (rule.until != null && candidate.compareTo(rule.until!) > 0) return;
      if (candidate.compareTo(to) > 0) return;
      if (_inRange(candidate, from, to)) yield candidate;
    }
  }

  static CivilDate? _yearly(CivilDate start, int years) =>
      _checked(start.year + years, start.month, start.day);

  static CivilDate? _monthly(CivilDate start, int months) {
    final monthIndex = start.year * 12 + start.month - 1 + months;
    return _checked(monthIndex ~/ 12, monthIndex % 12 + 1, start.day);
  }

  static CivilDate? _checked(int year, int month, int day) {
    if (year < CivilDate.minYear || year > CivilDate.maxYear) return null;
    try {
      return CivilDate.checked(year, month, day);
    } on ArgumentError {
      return null;
    }
  }

  static bool _inRange(CivilDate value, CivilDate from, CivilDate to) =>
      value.compareTo(from) >= 0 && value.compareTo(to) <= 0;
}
