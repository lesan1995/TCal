final class LunarDate {
  const LunarDate(this.year, this.month, this.day, {this.isLeapMonth = false})
    : assert(month >= 1 && month <= 12),
      assert(day >= 1 && day <= 30);

  final int year;
  final int month;
  final int day;
  final bool isLeapMonth;

  @override
  bool operator ==(Object other) =>
      other is LunarDate &&
      year == other.year &&
      month == other.month &&
      day == other.day &&
      isLeapMonth == other.isLeapMonth;

  @override
  int get hashCode => Object.hash(year, month, day, isLeapMonth);
}
