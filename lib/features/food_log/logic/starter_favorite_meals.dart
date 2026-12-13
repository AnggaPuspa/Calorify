import 'package:calorify/features/favorite_food/favorite_food.dart';

List<FavoriteMeal> starterFavoriteMeals() {
  return [
    FavoriteMeal(id: 'nasi-putih', name: 'Nasi putih', calories: 204),
    FavoriteMeal(id: 'telur-rebus', name: 'Telur rebus', calories: 78),
    FavoriteMeal(id: 'pisang', name: 'Pisang', calories: 105),
    FavoriteMeal(id: 'tempe-goreng', name: 'Tempe goreng', calories: 150),
    FavoriteMeal(id: 'es-teh-manis', name: 'Es teh manis', calories: 90),
  ];
}

Future<void> ensureStarterFavorites(FavoriteMealRepository favorites) async {
  for (final meal in starterFavoriteMeals()) {
    if (await favorites.findById(meal.id) != null) continue;
    await favorites.add(meal);
  }
}
