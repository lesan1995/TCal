import 'package:calendar_core/calendar_core.dart';
import 'package:test/test.dart';

void main() {
  test('keeps an override key for a skipped occurrence', () {
    const occurrence = ResolvedOccurrence(
      originalCivilDate: CivilDate(2024, 12, 31),
    );
    expect(occurrence.isSkipped, isTrue);
    expect(occurrence.originalOccurrenceCivilDateKey, 20241231);
  });
}
