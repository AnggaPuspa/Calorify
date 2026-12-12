import 'package:calorify/features/food_log/logic/meal_entry.dart';
import 'package:calorify/features/food_log/storage/meal_repository.dart';
import 'package:calorify/shared/format/format.dart';
import 'package:material_ui/material_ui.dart';

class TodayMealRowData {
  const TodayMealRowData({
    required this.title,
    this.subtitle,
    required this.calories,
  });

  final String title;
  final String? subtitle;
  final int calories;

  String get calorieLabel => '${formatEnergyNumber(calories)} kkal';
}

class TodayViewModel extends ChangeNotifier {
  TodayViewModel({
    required MealRepository meals,
    required this.calorieTarget,
    DateTime? day,
  }) : _meals = meals,
       day = day ?? DateTime.now();

  final MealRepository _meals;
  final int calorieTarget;
  final DateTime day;

  List<TodayMealRowData> mealRows = const [];
  int eatenCalories = 0;
  int remaining = 0;

  String get remainingText => formatEnergyNumber(remaining);

  String get targetText => formatEnergyNumber(calorieTarget);

  String get eatenText => formatEnergyNumber(eatenCalories);

  String get dateLabel => shortCalendarLabel(day);

  Future<void> reload() async {
    final entries = await _meals.mealsOn(day);
    eatenCalories = await _meals.totalCaloriesOn(day);
    remaining = await _meals.remainingOn(day, calorieTarget);
    mealRows = [
      for (final meal in entries) _rowFromMeal(meal),
    ];
    notifyListeners();
  }

  TodayMealRowData _rowFromMeal(MealEntry meal) {
    return TodayMealRowData(title: meal.name, calories: meal.calories);
  }
}
