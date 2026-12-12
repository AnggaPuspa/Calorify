import 'meal_entry.dart';

List<MealEntry> uniqueRecentMeals(List<MealEntry> meals) {
  final seen = <String>{};
  final unique = <MealEntry>[];
  for (final meal in meals.reversed) {
    if (!seen.add(meal.name)) continue;
    unique.add(meal);
  }
  return unique;
}
