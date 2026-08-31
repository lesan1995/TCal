import 'civil_date.dart';
import 'lunar_date.dart';
import 'recurrence.dart';

final class CalendarEvent {
  const CalendarEvent({
    required this.id,
    required this.title,
    required this.calendarType,
    required this.allDay,
    required this.recurrence,
    this.solarDate,
    this.lunarDate,
    this.note,
    this.color,
    this.timeZoneId = 'Asia/Ho_Chi_Minh',
  });

  final String id;
  final String title;
  final CalendarType calendarType;
  final bool allDay;
  final CivilDate? solarDate;
  final LunarDate? lunarDate;
  final String? note;
  final String? color;
  final RecurrenceRule recurrence;
  final String timeZoneId;

  void validate() {
    if (id.isEmpty) throw ArgumentError.value(id, 'id', 'Must not be empty.');
    if (title.trim().isEmpty)
      throw ArgumentError.value(title, 'title', 'Must not be blank.');
    if (calendarType == CalendarType.solar &&
        (solarDate == null || lunarDate != null)) {
      throw ArgumentError('A solar event stores only solarDate.');
    }
    if (calendarType == CalendarType.lunar &&
        (lunarDate == null || solarDate != null)) {
      throw ArgumentError('A lunar event stores only lunarDate.');
    }
    if (recurrence.calendarType != calendarType) {
      throw ArgumentError('Event and recurrence calendar types must match.');
    }
    recurrence.validate();
  }
}
