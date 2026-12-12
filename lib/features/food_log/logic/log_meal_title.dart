import 'meal_session.dart';

String logMealTitle(DateTime at) {
  return mealSessionForHour(at).logTitle;
}

MealSession mealSessionForHour(DateTime at) {
  final hour = at.hour;
  if (hour < 11) return MealSession.breakfast;
  if (hour < 15) return MealSession.lunch;
  if (hour < 19) return MealSession.snack;
  return MealSession.dinner;
}
