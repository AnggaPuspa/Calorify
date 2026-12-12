import 'meal_entry.dart';
import 'meal_session.dart';

class SessionCalorieSummary {
  const SessionCalorieSummary({
    required this.session,
    required this.previewName,
    required this.calories,
  });

  final MealSession session;
  final String? previewName;
  final int calories;
}

List<SessionCalorieSummary> sessionCalorieSummaries(List<MealEntry> meals) {
  return [
    for (final session in MealSession.values)
      _summaryFor(session, meals),
  ];
}

SessionCalorieSummary _summaryFor(
  MealSession session,
  List<MealEntry> meals,
) {
  final matched = [
    for (final meal in meals)
      if (meal.session == session) meal,
  ];
  return SessionCalorieSummary(
    session: session,
    previewName: matched.isEmpty
        ? null
        : matched.map((meal) => meal.name).join(', '),
    calories: matched.fold(0, (sum, meal) => sum + meal.calories),
  );
}
