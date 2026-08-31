import 'package:calendar_core/calendar_core.dart';
import 'package:test/test.dart';

void main() {
  test('accepts an explicit approximate reminder preference', () {
    expect(
      () => const Reminder(
        id: 'reminder-1',
        minutesBefore: 15,
        deliveryPreference: ReminderDeliveryPreference.approximate,
      ).validate(),
      returnsNormally,
    );
  });

  test('rejects negative reminder offsets', () {
    expect(
      () => const Reminder(
        id: 'reminder-1',
        minutesBefore: -1,
        deliveryPreference: ReminderDeliveryPreference.none,
      ).validate(),
      throwsArgumentError,
    );
  });
}
