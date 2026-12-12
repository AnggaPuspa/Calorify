import 'package:calorify/shared/storage/storage.dart';

import 'daily_calorie_summary.dart';
import 'meal_entry.dart';

const int calorieHistoryChartDayCount = 7;

class CalorieBarPoint {
  const CalorieBarPoint({required this.label, required this.calories});

  final String label;
  final double calories;
}

class CalorieRangeStats {
  const CalorieRangeStats({
    required this.averageDailyCalories,
    required this.daysOnTarget,
    required this.daysCounted,
    required this.loggedDaysNewestFirst,
    required this.chartBars,
  });

  final int averageDailyCalories;
  final int daysOnTarget;
  final int daysCounted;
  final List<DailyCalorieSummary> loggedDaysNewestFirst;
  final List<CalorieBarPoint> chartBars;
}

CalorieRangeStats buildCalorieRangeStats({
  required List<MealEntry> meals,
  required int calorieTarget,
  required DateTime rangeStart,
  required DateTime rangeEnd,
}) {
  final start = _dateOnly(rangeStart);
  final end = _dateOnly(rangeEnd);
  if (end.isBefore(start)) {
    throw FormatException(
      'Rentang "${calendarDay(rangeStart)}"–"${calendarDay(rangeEnd)}" '
      'tidak valid. Diharapkan tanggal akhir >= tanggal awal.',
    );
  }
  final inRange = meals.where((meal) => _inRange(meal.eatenOn, start, end));
  final byDay = {
    for (final summary in dailyCalorieSummaries(inRange.toList()))
      calendarDay(summary.day): summary,
  };
  final daysCounted = end.difference(start).inDays + 1;
  final total = byDay.values.fold(0, (sum, day) => sum + day.calories);
  return CalorieRangeStats(
    averageDailyCalories: daysCounted == 0 ? 0 : (total / daysCounted).round(),
    daysOnTarget: _daysOnTarget(byDay, start, daysCounted, calorieTarget),
    daysCounted: daysCounted,
    loggedDaysNewestFirst: byDay.values.toList()
      ..sort((left, right) => right.day.compareTo(left.day)),
    chartBars: _chartBars(byDay, start, end),
  );
}

int _daysOnTarget(
  Map<String, DailyCalorieSummary> byDay,
  DateTime start,
  int daysCounted,
  int calorieTarget,
) {
  var onTarget = 0;
  for (var offset = 0; offset < daysCounted; offset++) {
    final day = start.add(Duration(days: offset));
    final calories = byDay[calendarDay(day)]?.calories ?? 0;
    if (calories <= calorieTarget) onTarget += 1;
  }
  return onTarget;
}

List<CalorieBarPoint> _chartBars(
  Map<String, DailyCalorieSummary> byDay,
  DateTime start,
  DateTime end,
) {
  final count = end.difference(start).inDays + 1;
  final shown = count < calorieHistoryChartDayCount
      ? count
      : calorieHistoryChartDayCount;
  final first = end.subtract(Duration(days: shown - 1));
  return [
    for (var offset = 0; offset < shown; offset++)
      _bar(byDay, first.add(Duration(days: offset))),
  ];
}

CalorieBarPoint _bar(
  Map<String, DailyCalorieSummary> byDay,
  DateTime day,
) {
  return CalorieBarPoint(
    label: '${day.day}',
    calories: (byDay[calendarDay(day)]?.calories ?? 0).toDouble(),
  );
}

DateTime _dateOnly(DateTime day) {
  return DateTime(day.year, day.month, day.day);
}

bool _inRange(DateTime day, DateTime start, DateTime end) {
  final value = _dateOnly(day);
  if (value.isBefore(start)) return false;
  return !value.isAfter(end);
}
