import 'package:calorify/features/food_log/logic/calorie_history_bounds.dart';
import 'package:calorify/features/food_log/logic/calorie_range_stats.dart';
import 'package:calorify/features/food_log/logic/daily_calorie_summary.dart';
import 'package:calorify/features/food_log/logic/meal_entry.dart';
import 'package:calorify/features/food_log/storage/meal_repository.dart';
import 'package:calorify/shared/format/format.dart';
import 'package:calorify/shared/storage/storage.dart';
import 'package:material_ui/material_ui.dart';

class HistoryMealRow {
  const HistoryMealRow({
    required this.id,
    required this.title,
    required this.calorieLabel,
    required this.meta,
  });

  final String id;
  final String title;
  final String calorieLabel;
  final String meta;
}

class CalorieHistoryDayRow {
  const CalorieHistoryDayRow({
    required this.day,
    required this.value,
    required this.meta,
  });

  final DateTime day;
  final String value;
  final String meta;
}

class CalorieHistoryViewModel extends ChangeNotifier {
  CalorieHistoryViewModel({
    required MealRepository meals,
    required this.calorieTarget,
    DateTime? today,
  }) : _meals = meals,
       today = today ?? DateTime.now(),
       focusedDay = today ?? DateTime.now() {
    _meals.addRefreshListener(reload);
  }

  final MealRepository _meals;
  int calorieTarget;
  final DateTime today;

  CalorieHistoryRange range = CalorieHistoryRange.day;
  DateTime focusedDay;
  List<HistoryMealRow> mealRows = const [];
  int dayTotalCalories = 0;
  CalorieRangeStats? periodStats;

  bool get showsDayList => range == CalorieHistoryRange.day;

  String get dateLabel => shortCalendarLabel(focusedDay);

  String get monthTitle => monthYearLabel(focusedDay);

  String get dayTotalText => '${formatEnergyNumber(dayTotalCalories)} kkal';

  String get averageText {
    return formatEnergyNumber(periodStats?.averageDailyCalories ?? 0);
  }

  String get periodCaption {
    final stats = periodStats;
    if (stats == null) return '';
    return 'Target ${formatEnergyNumber(calorieTarget)} kkal · '
        '${stats.daysOnTarget} dari ${stats.daysCounted} hari sesuai target';
  }

  List<CalorieBarPoint> get chartBars => periodStats?.chartBars ?? const [];

  List<CalorieHistoryDayRow> get dailyRows {
    final stats = periodStats;
    if (stats == null) return const [];
    return [for (final day in stats.loggedDaysNewestFirst) _dayRow(day)];
  }

  bool get canGoNextMonth {
    final next = DateTime(focusedDay.year, focusedDay.month + 1, 1);
    return !next.isAfter(DateTime(today.year, today.month, 1));
  }

  void selectRange(CalorieHistoryRange next) {
    range = next;
    notifyListeners();
  }

  Future<void> showFocusedDay() async {
    range = CalorieHistoryRange.day;
    focusedDay = DateTime(today.year, today.month, today.day);
    await reload();
  }

  Future<void> shiftMonth(int delta) async {
    final next = DateTime(focusedDay.year, focusedDay.month + delta, 1);
    if (delta > 0 && !canGoNextMonth) return;
    focusedDay = next.isAfter(today) ? today : next;
    await reload();
  }

  Future<void> removeMeal(String id) async {
    await _meals.remove(id);
    await reload();
  }

  Future<void> openDay(DateTime day) async {
    focusedDay = DateTime(day.year, day.month, day.day);
    range = CalorieHistoryRange.day;
    await reload();
  }

  Future<void> applyCalorieTarget(int target) async {
    calorieTarget = target;
    await reload();
  }

  Future<void> reload() async {
    final bounds = calorieHistoryBounds(
      range: range,
      focusedDay: focusedDay,
      today: today,
    );
    final meals = await _meals.mealsBetween(bounds.start, bounds.end);
    dayTotalCalories = meals
        .where((meal) => calendarDay(meal.eatenOn) == calendarDay(focusedDay))
        .fold(0, (sum, meal) => sum + meal.calories);
    mealRows = [
      for (final meal in meals.where(_onFocusedDay)) _rowFromMeal(meal),
    ];
    periodStats = buildCalorieRangeStats(
      meals: meals,
      calorieTarget: calorieTarget,
      rangeStart: bounds.start,
      rangeEnd: bounds.end,
    );
    notifyListeners();
  }

  bool _onFocusedDay(MealEntry meal) {
    return calendarDay(meal.eatenOn) == calendarDay(focusedDay);
  }

  HistoryMealRow _rowFromMeal(MealEntry meal) {
    return HistoryMealRow(
      id: meal.id,
      title: meal.name,
      calorieLabel: '${formatEnergyNumber(meal.calories)} kkal',
      meta: meal.session.label,
    );
  }

  CalorieHistoryDayRow _dayRow(DailyCalorieSummary summary) {
    final isToday = calendarDay(summary.day) == calendarDay(today);
    final prefix = isToday ? 'Hari ini' : shortCalendarLabel(summary.day);
    return CalorieHistoryDayRow(
      day: summary.day,
      value: '${formatEnergyNumber(summary.calories)} kkal',
      meta: '$prefix · ${summary.itemCount} item',
    );
  }

  @override
  void dispose() {
    _meals.removeRefreshListener(reload);
    super.dispose();
  }
}
