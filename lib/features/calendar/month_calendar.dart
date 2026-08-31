import 'package:flutter/material.dart';

class MonthCalendar extends StatelessWidget {
  const MonthCalendar({
    super.key,
    required this.month,
    this.eventDateKeys = const {},
    this.onDateSelected,
  });

  final DateTime month;
  final Set<int> eventDateKeys;
  final ValueChanged<DateTime>? onDateSelected;

  @override
  Widget build(BuildContext context) {
    final first = DateTime(month.year, month.month);
    final start = first.subtract(
      Duration(days: first.weekday - DateTime.monday),
    );
    final today = DateUtils.dateOnly(DateTime.now());
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: 42,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: .85,
      ),
      itemBuilder: (context, index) {
        final date = start.add(Duration(days: index));
        final dateKey = date.year * 10000 + date.month * 100 + date.day;
        final isCurrentMonth = date.month == month.month;
        final isToday = DateUtils.isSameDay(date, today);
        return Semantics(
          label: 'Ngày ${date.day}/${date.month}/${date.year}',
          child: InkWell(
            onTap: () => onDateSelected?.call(DateUtils.dateOnly(date)),
            child: Card(
              color: isToday
                  ? Theme.of(context).colorScheme.primaryContainer
                  : null,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${date.day}',
                      style: TextStyle(
                        color: isCurrentMonth
                            ? null
                            : Theme.of(context).disabledColor,
                      ),
                    ),
                    const Spacer(),
                    if (eventDateKeys.contains(dateKey))
                      const Align(
                        alignment: Alignment.center,
                        child: Icon(Icons.circle, size: 7),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
