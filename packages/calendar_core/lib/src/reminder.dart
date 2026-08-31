enum ReminderDeliveryPreference { exact, approximate, none }

enum ReminderScheduleState {
  exactScheduled,
  approximateScheduled,
  pendingWindow,
  needsExactPermission,
  notificationPermissionDenied,
  deferred,
  failed,
  missedWhileLocked,
}

final class Reminder {
  const Reminder({
    required this.id,
    required this.minutesBefore,
    required this.deliveryPreference,
  });

  final String id;
  final int minutesBefore;
  final ReminderDeliveryPreference deliveryPreference;

  void validate() {
    if (id.isEmpty) throw ArgumentError.value(id, 'id', 'Must not be empty.');
    if (minutesBefore < 0) {
      throw ArgumentError.value(
        minutesBefore,
        'minutesBefore',
        'Must not be negative.',
      );
    }
  }
}
