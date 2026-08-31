import 'package:calendar_core/calendar_core.dart';
import 'package:test/test.dart';

void main() {
  group('CivilDate', () {
    test('accepts both supported boundaries', () {
      expect(CivilDate.checked(1900, 1, 1), isA<CivilDate>());
      expect(CivilDate.checked(2100, 12, 31), isA<CivilDate>());
    });

    test('rejects invalid or out-of-range dates', () {
      expect(() => CivilDate.checked(1899, 12, 31), throwsArgumentError);
      expect(() => CivilDate.checked(2101, 1, 1), throwsArgumentError);
      expect(() => CivilDate.checked(2025, 2, 29), throwsArgumentError);
    });
  });

  test('CivilDateKey round-trips and formats through calendar_core', () {
    const date = CivilDate(2024, 12, 31);
    final key = CivilDateKey.encode(date);
    expect(key, 20241231);
    expect(CivilDateKey.decode(key), date);
    expect(CivilDateKey.format(key), '2024-12-31');
  });
}
