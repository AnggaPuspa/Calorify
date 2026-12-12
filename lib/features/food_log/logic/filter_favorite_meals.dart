import 'package:calorify/features/favorite_food/favorite_food.dart';

List<FavoriteMeal> filterFavoriteMeals(
  List<FavoriteMeal> meals,
  String query,
) {
  final needle = query.trim().toLowerCase();
  if (needle.isEmpty) return List.unmodifiable(meals);
  return [
    for (final meal in meals)
      if (meal.name.toLowerCase().contains(needle)) meal,
  ];
}
