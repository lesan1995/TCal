import 'package:calendar_core/calendar_core.dart';

abstract interface class NotificationScheduler {
  Future<void> cancelAllTCalSchedules();

  Future<ReminderScheduleState> schedule({
    required CalendarEvent event,
    required Reminder reminder,
    required DateTime occurrenceStart,
  });
}

final class NoopNotificationScheduler implements NotificationScheduler {
  const NoopNotificationScheduler();

  @override
  Future<void> cancelAllTCalSchedules() async {}

  @override
  Future<ReminderScheduleState> schedule({
    required CalendarEvent event,
    required Reminder reminder,
    required DateTime occurrenceStart,
  }) async => ReminderScheduleState.pendingWindow;
}
