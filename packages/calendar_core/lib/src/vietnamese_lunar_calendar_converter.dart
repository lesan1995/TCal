import 'dart:math' as math;

import 'civil_date.dart';
import 'lunar_calendar_converter.dart';
import 'lunar_date.dart';

/// Astronomical Vietnamese lunar calendar converter for UTC+7.
///
/// The implementation follows the published new-moon and solar-longitude
/// equations used by the Vietnamese calendar convention. It deliberately has
/// no runtime data dependency and is verified against the pinned test oracle.
final class VietnameseLunarCalendarConverter implements LunarCalendarConverter {
  const VietnameseLunarCalendarConverter();

  static const _timeZone = 7;
  static const _newMoonEpoch = 2415021.076998695;
  static const _synodicMonth = 29.530588853;

  @override
  LunarDate solarToLunar(CivilDate date) {
    final dayNumber = _jdFromDate(date.day, date.month, date.year);
    var k = ((dayNumber - _newMoonEpoch) / _synodicMonth).floor();
    var monthStart = _newMoonDay(k + 1);
    if (monthStart > dayNumber) monthStart = _newMoonDay(k);
    var a11 = _lunarMonth11(date.year);
    var b11 = a11;
    var lunarYear = date.year;
    if (a11 >= monthStart) {
      lunarYear = date.year;
      a11 = _lunarMonth11(date.year - 1);
    } else {
      lunarYear = date.year + 1;
      b11 = _lunarMonth11(date.year + 1);
    }
    final lunarDay = dayNumber - monthStart + 1;
    final diff = ((monthStart - a11) / 29).floor();
    var lunarMonth = diff + 11;
    var isLeapMonth = false;
    if (b11 - a11 > 365) {
      final leapMonthDiff = _leapMonthOffset(a11);
      if (diff >= leapMonthDiff) {
        lunarMonth = diff + 10;
        if (diff == leapMonthDiff) isLeapMonth = true;
      }
    }
    if (lunarMonth > 12) lunarMonth -= 12;
    if (lunarMonth >= 11 && diff < 4) lunarYear -= 1;
    return LunarDate(lunarYear, lunarMonth, lunarDay, isLeapMonth: isLeapMonth);
  }

  @override
  CivilDate lunarToSolar(LunarDate date) {
    final a11 = date.month < 11 ? _lunarMonth11(date.year - 1) : _lunarMonth11(date.year);
    final b11 = date.month < 11 ? _lunarMonth11(date.year) : _lunarMonth11(date.year + 1);
    final k = (0.5 + (a11 - _newMoonEpoch) / _synodicMonth).floor();
    var offset = date.month - 11;
    if (offset < 0) offset += 12;
    if (b11 - a11 > 365) {
      final leapOffset = _leapMonthOffset(a11);
      var leapMonth = leapOffset - 2;
      if (leapMonth < 0) leapMonth += 12;
      if (date.isLeapMonth && date.month != leapMonth) {
        throw ArgumentError('The requested lunar leap month does not exist.');
      }
      if (date.isLeapMonth || offset >= leapOffset) offset++;
    } else if (date.isLeapMonth) {
      throw ArgumentError('The requested lunar year has no leap month.');
    }
    final result = _jdToDate(_newMoonDay(k + offset) + date.day - 1);
    return CivilDate.checked(result.$1, result.$2, result.$3);
  }

  int _lunarMonth11(int year) {
    final off = _jdFromDate(31, 12, year) - 2415021;
    final k = (off / _synodicMonth).floor();
    var newMoon = _newMoonDay(k);
    if (_sunLongitudeSector(newMoon) >= 9) newMoon = _newMoonDay(k - 1);
    return newMoon;
  }

  int _leapMonthOffset(int a11) {
    final k = (0.5 + (a11 - _newMoonEpoch) / _synodicMonth).floor();
    var last = 0;
    var index = 1;
    var sector = _sunLongitudeSector(_newMoonDay(k + index));
    do {
      last = sector;
      index++;
      sector = _sunLongitudeSector(_newMoonDay(k + index));
    } while (sector != last && index < 15);
    return index - 1;
  }

  int _newMoonDay(int k) => (_newMoon(k) + 0.5 + _timeZone / 24).floor();

  int _sunLongitudeSector(int dayNumber) =>
      (_sunLongitude(dayNumber - 0.5 - _timeZone / 24) / math.pi * 6).floor();

  double _newMoon(int k) {
    final t = k / 1236.85;
    final t2 = t * t;
    final t3 = t2 * t;
    final dr = math.pi / 180;
    var jd = 2415020.75933 + 29.53058868 * k + 0.0001178 * t2 - 0.000000155 * t3;
    jd += 0.00033 * math.sin((166.56 + 132.87 * t - 0.009173 * t2) * dr);
    final m = 359.2242 + 29.10535608 * k - 0.0000333 * t2 - 0.00000347 * t3;
    final mPrime = 306.0253 + 385.81691806 * k + 0.0107306 * t2 + 0.00001236 * t3;
    final f = 21.2964 + 390.67050646 * k - 0.0016528 * t2 - 0.00000239 * t3;
    final correction = (0.1734 - 0.000393 * t) * math.sin(m * dr) +
        0.0021 * math.sin(2 * m * dr) -
        0.4068 * math.sin(mPrime * dr) +
        0.0161 * math.sin(2 * mPrime * dr) -
        0.0004 * math.sin(3 * mPrime * dr) +
        0.0104 * math.sin(2 * f * dr) -
        0.0051 * math.sin((m + mPrime) * dr) -
        0.0074 * math.sin((m - mPrime) * dr) +
        0.0004 * math.sin((2 * f + m) * dr) -
        0.0004 * math.sin((2 * f - m) * dr) -
        0.0006 * math.sin((2 * f + mPrime) * dr) +
        0.0010 * math.sin((2 * f - mPrime) * dr) +
        0.0005 * math.sin((2 * mPrime + m) * dr);
    final deltaT = t < -11
        ? 0.001 + 0.000839 * t + 0.0002261 * t2 - 0.00000845 * t3 - 0.000000081 * t * t3
        : -0.000278 + 0.000265 * t + 0.000262 * t2;
    return jd + correction - deltaT;
  }

  double _sunLongitude(double dayNumber) {
    final t = (dayNumber - 2451545.0) / 36525;
    final t2 = t * t;
    final dr = math.pi / 180;
    final m = 357.52910 + 35999.05030 * t - 0.0001559 * t2 - 0.00000048 * t2 * t;
    final l0 = 280.46645 + 36000.76983 * t + 0.0003032 * t2;
    final delta = (1.914600 - 0.004817 * t - 0.000014 * t2) * math.sin(dr * m) +
        (0.019993 - 0.000101 * t) * math.sin(2 * dr * m) +
        0.000290 * math.sin(3 * dr * m);
    var longitude = (l0 + delta) * dr;
    longitude -= math.pi * 2 * (longitude / (math.pi * 2)).floor();
    return longitude;
  }

  int _jdFromDate(int day, int month, int year) {
    final a = ((14 - month) / 12).floor();
    final y = year + 4800 - a;
    final m = month + 12 * a - 3;
    var jd = day + ((153 * m + 2) / 5).floor() + 365 * y + (y / 4).floor() - (y / 100).floor() + (y / 400).floor() - 32045;
    if (jd < 2299161) jd = day + ((153 * m + 2) / 5).floor() + 365 * y + (y / 4).floor() - 32083;
    return jd;
  }

  (int, int, int) _jdToDate(int jd) {
    late int b;
    late int c;
    if (jd > 2299160) {
      final a = jd + 32044;
      b = ((4 * a + 3) / 146097).floor();
      c = a - (b * 146097 / 4).floor();
    } else {
      b = 0;
      c = jd + 32082;
    }
    final d = ((4 * c + 3) / 1461).floor();
    final e = c - (1461 * d / 4).floor();
    final m = ((5 * e + 2) / 153).floor();
    final day = e - ((153 * m + 2) / 5).floor() + 1;
    final month = m + 3 - 12 * (m / 10).floor();
    final year = b * 100 + d - 4800 + (m / 10).floor();
    return (year, month, day);
  }
}
