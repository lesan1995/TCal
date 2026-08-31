final class CivilDate implements Comparable<CivilDate> {
  const CivilDate(this.year, this.month, this.day)
    : assert(year >= minYear && year <= maxYear),
      assert(month >= 1 && month <= 12),
      assert(day >= 1 && day <= 31);

  static const minYear = 1900;
  static const maxYear = 2100;

  final int year;
  final int month;
  final int day;

  factory CivilDate.checked(int year, int month, int day) {
    if (year < minYear || year > maxYear) {
      throw ArgumentError.value(
        year,
        'year',
        'Must be from $minYear to $maxYear.',
      );
    }
    final date = DateTime.utc(year, month, day);
    if (date.year != year || date.month != month || date.day != day) {
      throw ArgumentError('Invalid civil date: $year-$month-$day');
    }
    return CivilDate(year, month, day);
  }

  @override
  int compareTo(CivilDate other) => (year * 10000 + month * 100 + day)
      .compareTo(other.year * 10000 + other.month * 100 + other.day);

  @override
  bool operator ==(Object other) =>
      other is CivilDate &&
      year == other.year &&
      month == other.month &&
      day == other.day;

  @override
  int get hashCode => Object.hash(year, month, day);
}
