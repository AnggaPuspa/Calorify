import 'package:calorify/features/favorite_food/favorite_food.dart';
import 'package:calorify/features/food_log/logic/filter_favorite_meals.dart';
import 'package:calorify/features/food_log/logic/manual_meal_input.dart';
import 'package:calorify/features/food_log/logic/meal_session.dart';
import 'package:calorify/features/food_log/logic/meal_entry.dart';
import 'package:calorify/features/food_log/logic/starter_favorite_meals.dart';
import 'package:calorify/features/food_log/logic/unique_recent_meals.dart';
import 'package:calorify/features/food_log/storage/meal_repository.dart';
import 'package:calorify/shared/format/format.dart';
import 'package:material_ui/material_ui.dart';

class LogFoodViewModel extends ChangeNotifier {
  LogFoodViewModel({
    required MealRepository meals,
    required FavoriteMealRepository favorites,
    required this.session,
    DateTime? day,
  }) : _meals = meals,
       _favorites = favorites,
       day = day ?? DateTime.now();

  final MealRepository _meals;
  final FavoriteMealRepository _favorites;
  final MealSession session;
  final DateTime day;

  String query = '';
  List<FavoriteMeal> favorites = const [];
  List<MealEntry> recentMeals = const [];
  int recentItemCount = 0;
  final Map<String, String> _loggedFavoriteIds = {};
  final Set<String> _pendingFavoriteIds = {};
  final Set<String> _pendingRecentIds = {};
  var _savingManual = false;

  String get title => session.logTitle;

  String get quickAddTitle => 'Tambah cepat · ${session.label}';

  List<FavoriteMeal> get visibleFavorites {
    return filterFavoriteMeals(favorites, query);
  }

  String get recentSubtitle => '$recentItemCount item';

  void setQuery(String value) {
    query = value;
    notifyListeners();
  }

  Future<void> reload() async {
    await ensureStarterFavorites(_favorites);
    favorites = await _favorites.meals();
    final start = day.subtract(const Duration(days: 6));
    final recent = await _meals.mealsBetween(start, day);
    recentMeals = uniqueRecentMeals(recent);
    recentItemCount = recentMeals.length;
    notifyListeners();
  }

  bool isFavoriteLogged(FavoriteMeal favorite) {
    return _loggedFavoriteIds.containsKey(favorite.id);
  }

  Future<void> addFavorite(FavoriteMeal favorite) async {
    if (isFavoriteLogged(favorite)) return;
    if (!_pendingFavoriteIds.add(favorite.id)) return;
    try {
      final mealId = await _addLoggedMeal(
        idPrefix: favorite.id,
        name: favorite.name,
        calories: favorite.calories,
      );
      _loggedFavoriteIds[favorite.id] = mealId;
      notifyListeners();
    } finally {
      _pendingFavoriteIds.remove(favorite.id);
    }
  }

  Future<void> undoFavorite(FavoriteMeal favorite) async {
    final mealId = _loggedFavoriteIds.remove(favorite.id);
    if (mealId == null) {
      throw FormatException(
        'Favorit "${favorite.name}" belum ditambahkan di sesi ini. '
        'Diharapkan makanan yang baru saja dicatat.',
      );
    }
    await _meals.remove(mealId);
    await reload();
  }

  Future<void> addRecent(MealEntry meal) async {
    if (!_pendingRecentIds.add(meal.id)) return;
    try {
      await _addLoggedMeal(
        idPrefix: meal.id,
        name: meal.name,
        calories: meal.calories,
      );
    } finally {
      _pendingRecentIds.remove(meal.id);
    }
  }

  Future<void> saveManual(ManualMealDraft draft) async {
    if (_savingManual) return;
    _savingManual = true;
    try {
      await _addLoggedMeal(
        idPrefix: 'manual',
        name: draft.name,
        calories: draft.calories,
      );
      await _storeFavorite(draft);
    } finally {
      _savingManual = false;
    }
  }

  Future<void> _storeFavorite(ManualMealDraft draft) async {
    if (!draft.saveToFavorites) return;
    final id = favoriteIdFromName(draft.name);
    if (await _favorites.findById(id) != null) return;
    await _favorites.add(
      FavoriteMeal(id: id, name: draft.name, calories: draft.calories),
    );
    await reload();
  }

  Future<String> _addLoggedMeal({
    required String idPrefix,
    required String name,
    required int calories,
  }) async {
    final id = '$idPrefix-${DateTime.now().microsecondsSinceEpoch}';
    await _meals.add(
      MealEntry(
        id: id,
        name: name,
        calories: calories,
        eatenOn: day,
        session: session,
      ),
    );
    await reload();
    return id;
  }

  String calorieLabel(FavoriteMeal meal) {
    return '${formatEnergyNumber(meal.calories)} kkal';
  }
}
