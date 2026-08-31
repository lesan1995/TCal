import 'civil_date.dart';

enum CalendarType { solar, lunar }

enum RecurrenceFrequency { none, yearly, monthly, weekly }

enum LunarLeapMonthPolicy { regular, leap, both }

final class RecurrenceRule {
  const RecurrenceRule({
    required this.calendarType,
    required this.frequency,
    this.interval = 1,
    this.weekdays = const {},
    this.afterCount,
    this.until,
    this.lunarLeapMonthPolicy = LunarLeapMonthPolicy.regular,
  }) : assert(interval > 0);

  final CalendarType calendarType;
  final RecurrenceFrequency frequency;
  final int interval;
  final Set<int> weekdays;
  final int? afterCount;
  final CivilDate? until;
  final LunarLeapMonthPolicy lunarLeapMonthPolicy;

  void validate() {
    if (afterCount != null && afterCount! <= 0) {
      throw ArgumentError.value(afterCount, 'afterCount', 'Must be positive.');
    }
    if (calendarType == CalendarType.lunar) {
      if (frequency != RecurrenceFrequency.none &&
          frequency != RecurrenceFrequency.yearly) {
        throw ArgumentError(
          'Lunar events support only none or yearly recurrence.',
        );
      }
      if (frequency == RecurrenceFrequency.yearly && interval != 1) {
        throw ArgumentError(
          'Yearly lunar recurrence has a fixed interval of 1.',
        );
      }
    } else {
      if (frequency == RecurrenceFrequency.weekly && weekdays.isEmpty) {
        throw ArgumentError('Weekly recurrence requires at least one weekday.');
      }
      if (frequency != RecurrenceFrequency.weekly && weekdays.isNotEmpty) {
        throw ArgumentError('Weekdays apply only to weekly recurrence.');
      }
    }
  }
}
