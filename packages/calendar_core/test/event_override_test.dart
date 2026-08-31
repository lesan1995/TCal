import 'package:calendar_core/calendar_core.dart';
import 'package:test/test.dart';

void main() {
  test('skip removes only the original occurrence', () {
    const one = CivilDate(2024, 1, 1);
    const two = CivilDate(2024, 2, 1);
    expect(
      OccurrenceOverrideApplier.apply(
        [one, two],
        [const EventOccurrenceOverride.skip(one)],
      ),
      [two],
    );
  });

  test(
    'replace replaces the original occurrence without extending the series',
    () {
      const one = CivilDate(2024, 1, 1);
      const two = CivilDate(2024, 2, 1);
      const moved = CivilDate(2024, 1, 3);
      expect(
        OccurrenceOverrideApplier.apply(
          [one, two],
          [const EventOccurrenceOverride.replace(one, moved)],
        ),
        [moved, two],
      );
    },
  );
}
