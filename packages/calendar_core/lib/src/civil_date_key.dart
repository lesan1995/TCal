import 'civil_date.dart';

final class CivilDateKey {
  const CivilDateKey._();

  static int encode(CivilDate date) =>
      date.year * 10000 + date.month * 100 + date.day;

  static CivilDate decode(int key) =>
      CivilDate.checked(key ~/ 10000, key ~/ 100 % 100, key % 100);

  static String format(int key) {
    final date = decode(key);
    return '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
