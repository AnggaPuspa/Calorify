import 'meal_entry.dart';
import 'remaining_calories.dart';

class MealLog {
  final List<MealEntry> _meals = [];

  void add(MealEntry meal) {
    final alreadyRecorded = _meals.any((existing) => existing.id == meal.id);
    if (alreadyRecorded) {
      throw FormatException(
        'Makanan dengan id "${meal.id}" sudah tercatat. '
        'Diharapkan id yang belum dipakai.',
      );
    }
    _meals.add(meal);
  }

  List<MealEntry> mealsOn(DateTime day) {
    final matched = _meals.where((meal) => _isSameDay(meal.eatenOn, day));
    return List.unmodifiable(matched);
  }

  int totalCaloriesOn(DateTime day) {
    final meals = mealsOn(day);
    return meals.fold(0, (sum, meal) => sum + meal.calories);
  }

  int remainingOn(DateTime day, int calorieTarget) {
    return remainingCalories(
      calorieTarget: calorieTarget,
      eatenCalories: totalCaloriesOn(day),
    );
  }
}

bool _isSameDay(DateTime left, DateTime right) {
  if (left.year != right.year) return false;
  if (left.month != right.month) return false;
  return left.day == right.day;
}
