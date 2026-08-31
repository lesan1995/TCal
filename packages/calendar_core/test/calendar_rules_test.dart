import 'package:calendar_core/calendar_core.dart';
import 'package:test/test.dart';

void main() {
  test('calendar rules version is a positive persisted cache key', () {
    expect(calendarRulesVersion, greaterThan(0));
  });
}
