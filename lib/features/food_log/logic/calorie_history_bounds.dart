enum CalorieHistoryRange { day, week, month }

class CalorieHistoryBounds {
  const CalorieHistoryBounds({required this.start, required this.end});

  final DateTime start;
  final DateTime end;
}

const int calorieHistoryWeekLength = 7;

CalorieHistoryBounds calorieHistoryBounds({
  required CalorieHistoryRange range,
  required DateTime focusedDay,
  required DateTime today,
}) {
  final day = DateTime(focusedDay.year, focusedDay.month, focusedDay.day);
  final now = DateTime(today.year, today.month, today.day);
  if (range == CalorieHistoryRange.day) {
    return CalorieHistoryBounds(start: day, end: day);
  }
  if (range == CalorieHistoryRange.week) {
    return CalorieHistoryBounds(
      start: day.subtract(const Duration(days: calorieHistoryWeekLength - 1)),
      end: day,
    );
  }
  final start = DateTime(day.year, day.month, 1);
  final last = DateTime(day.year, day.month + 1, 0);
  final end = _sameMonth(day, now) && now.isBefore(last) ? now : last;
  return CalorieHistoryBounds(start: start, end: end);
}

bool _sameMonth(DateTime left, DateTime right) {
  return left.year == right.year && left.month == right.month;
}
