import 'package:calorify/shared/storage/storage.dart';

import 'meal_entry.dart';

class DailyCalorieSummary {
  const DailyCalorieSummary({
    required this.day,
    required this.calories,
    required this.itemCount,
  });

  final DateTime day;
  final int calories;
  final int itemCount;
}

List<DailyCalorieSummary> dailyCalorieSummaries(List<MealEntry> meals) {
  final totals = <String, DailyCalorieSummary>{};
  for (final meal in meals) {
    final key = calendarDay(meal.eatenOn);
    final existing = totals[key];
    totals[key] = DailyCalorieSummary(
      day: DateTime(meal.eatenOn.year, meal.eatenOn.month, meal.eatenOn.day),
      calories: (existing?.calories ?? 0) + meal.calories,
      itemCount: (existing?.itemCount ?? 0) + 1,
    );
  }
  final days = totals.values.toList()
    ..sort((left, right) => right.day.compareTo(left.day));
  return days;
}
