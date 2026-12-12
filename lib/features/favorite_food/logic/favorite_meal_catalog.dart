import 'favorite_meal.dart';

class FavoriteMealCatalog {
  final List<FavoriteMeal> _meals = [];

  List<FavoriteMeal> get meals => List.unmodifiable(_meals);

  void add(FavoriteMeal meal) {
    final alreadySaved = _meals.any((existing) => existing.id == meal.id);
    if (alreadySaved) {
      throw FormatException(
        'Favorit dengan id "${meal.id}" sudah ada. '
        'Diharapkan id yang belum dipakai.',
      );
    }
    _meals.add(meal);
  }

  FavoriteMeal? findById(String id) {
    for (final meal in _meals) {
      if (meal.id == id) return meal;
    }
    return null;
  }

  void remove(String id) {
    final index = _meals.indexWhere((meal) => meal.id == id);
    if (index < 0) {
      throw FormatException(
        'Makanan favorit "$id" tidak ditemukan. '
        'Diharapkan id yang ada di daftar.',
      );
    }
    _meals.removeAt(index);
  }
}
