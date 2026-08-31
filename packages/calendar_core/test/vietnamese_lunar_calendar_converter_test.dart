import 'dart:convert';
import 'dart:io';

import 'package:calendar_core/calendar_core.dart';
import 'package:test/test.dart';

void main() {
  const converter = VietnameseLunarCalendarConverter();

  test('matches every pinned solar-to-lunar fixture case', () {
    final cases = jsonDecode(File('../../test/fixtures/lunar_oracle_v1.json').readAsStringSync()) as List<dynamic>;
    for (final value in cases) {
      final row = value as Map<String, dynamic>;
      final solar = row['solar'] as List<dynamic>;
      final lunar = row['lunar'] as List<dynamic>;
      final actual = converter.solarToLunar(CivilDate.checked(solar[2] as int, solar[1] as int, solar[0] as int));
      expect(actual, LunarDate(lunar[2] as int, lunar[1] as int, lunar[0] as int, isLeapMonth: lunar[3] == 1), reason: '$solar');
    }
  });

  test('round-trips every pinned lunar fixture case', () {
    final cases = jsonDecode(File('../../test/fixtures/lunar_oracle_v1.json').readAsStringSync()) as List<dynamic>;
    for (final value in cases) {
      final row = value as Map<String, dynamic>;
      final solar = row['solar'] as List<dynamic>;
      final lunar = row['lunar'] as List<dynamic>;
      final actual = converter.lunarToSolar(LunarDate(lunar[2] as int, lunar[1] as int, lunar[0] as int, isLeapMonth: lunar[3] == 1));
      expect(actual, CivilDate.checked(solar[2] as int, solar[1] as int, solar[0] as int), reason: '$lunar');
    }
  });
}
