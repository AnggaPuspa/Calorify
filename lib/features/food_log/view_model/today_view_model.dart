import 'package:calorify/features/food_log/logic/meal_session.dart';
import 'package:calorify/features/food_log/logic/session_calorie_summary.dart';
import 'package:calorify/features/food_log/storage/meal_repository.dart';
import 'package:calorify/shared/format/format.dart';
import 'package:material_ui/material_ui.dart';

class TodayMealRowData {
  const TodayMealRowData({
    required this.session,
    required this.title,
    this.subtitle,
    required this.calories,
  });

  final MealSession session;
  final String title;
  final String? subtitle;
  final int calories;

  String get calorieLabel => '${formatEnergyNumber(calories)} kkal';

  bool get canDelete => calories > 0;
}

class TodayViewModel extends ChangeNotifier {
  TodayViewModel({
    required MealRepository meals,
    required this.calorieTarget,
    DateTime? day,
  }) : _meals = meals,
       day = day ?? DateTime.now() {
    _meals.addRefreshListener(reload);
  }

  final MealRepository _meals;
  int calorieTarget;
  final DateTime day;

  List<TodayMealRowData> mealRows = const [];
  int eatenCalories = 0;
  int remaining = 0;

  String get remainingText => formatEnergyNumber(remaining);

  String get targetText => formatEnergyNumber(calorieTarget);

  String get eatenText => formatEnergyNumber(eatenCalories);

  String get dateLabel => shortCalendarLabel(day);

  Future<void> applyCalorieTarget(int target) async {
    calorieTarget = target;
    await reload();
  }

  Future<void> reload() async {
    final entries = await _meals.mealsOn(day);
    eatenCalories = await _meals.totalCaloriesOn(day);
    remaining = await _meals.remainingOn(day, calorieTarget);
    mealRows = [
      for (final summary in sessionCalorieSummaries(entries))
        TodayMealRowData(
          session: summary.session,
          title: summary.session.label,
          subtitle: summary.previewName,
          calories: summary.calories,
        ),
    ];
    notifyListeners();
  }

  Future<void> removeSession(MealSession session) async {
    await _meals.removeOnDay(day, session);
    await reload();
  }

  @override
  void dispose() {
    _meals.removeRefreshListener(reload);
    super.dispose();
  }
}
