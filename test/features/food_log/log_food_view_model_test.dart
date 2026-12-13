import 'dart:io';

import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/favorite_food/favorite_food.dart';
import 'package:calorify/features/food_log/food_log.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(sqfliteFfiInit);

  test('judul mengikuti jam dan favorit awal tersimpan ke SQLite', () {
    expect(logMealTitle(DateTime(2026, 12, 12, 12)), 'Catat Siang');
    expect(logMealTitle(DateTime(2026, 12, 12, 8)), 'Catat Sarapan');
    expect(
      addedMealMessage('Nasi putih', MealSession.breakfast),
      'Nasi putih ditambahkan ke Sarapan.',
    );
    expect(() => addedMealMessage('  ', MealSession.lunch), throwsFormatException);
    expect(
      filterFavoriteMeals(starterFavoriteMeals(), 'pisang').single.name,
      'Pisang',
    );
  });

  test('plus favorit menulis makanan hari ini ke SQLite', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();
    final day = DateTime(2026, 12, 12, 12);
    final model = LogFoodViewModel(
      meals: store.meals,
      favorites: store.favorites,
      session: MealSession.lunch,
      day: day,
    );
    await model.reload();

    expect(model.title, 'Catat Siang');
    expect(model.quickAddTitle, 'Tambah cepat · Siang');
    expect(model.visibleFavorites, hasLength(5));
    await model.addFavorite(model.visibleFavorites.first);
    expect(await store.meals.totalCaloriesOn(day), 204);
    expect((await store.meals.mealsOn(day)).single.session, MealSession.lunch);

    model.setQuery('teh');
    expect(model.visibleFavorites.single.name, 'Es teh manis');

    await store.close();
    await directory.delete(recursive: true);
  });

  test('input manual bisa masuk meals dan favorit', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();
    final day = DateTime(2026, 12, 12, 12);
    final model = LogFoodViewModel(
      meals: store.meals,
      favorites: store.favorites,
      session: MealSession.dinner,
      day: day,
    );
    await model.reload();
    await model.saveManual(
      readManualMeal(
        nameText: 'Nasi goreng',
        calorieText: '450',
        saveToFavorites: true,
      ),
    );

    expect(await store.meals.totalCaloriesOn(day), 450);
    expect(model.recentMeals.first.name, 'Nasi goreng');
    expect(
      (await store.favorites.findById('nasi-goreng'))?.calories,
      450,
    );
    expect(
      () => readManualMeal(
        nameText: '  ',
        calorieText: '450',
        saveToFavorites: false,
      ),
      throwsFormatException,
    );

    await store.close();
    await directory.delete(recursive: true);
  });

  test('plus tambah cepat bisa diurungkan sekali per favorit', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();
    final day = DateTime(2026, 12, 12);
    final model = LogFoodViewModel(
      meals: store.meals,
      favorites: store.favorites,
      session: MealSession.lunch,
      day: day,
    );
    await model.reload();
    final favorite = model.favorites.first;

    await model.addFavorite(favorite);
    await model.addFavorite(favorite);
    expect(await store.meals.totalCaloriesOn(day), favorite.calories);
    expect(model.isFavoriteLogged(favorite), isTrue);

    await model.undoFavorite(favorite);
    expect(await store.meals.totalCaloriesOn(day), 0);
    expect(model.isFavoriteLogged(favorite), isFalse);
    expect(
      () => model.undoFavorite(favorite),
      throwsFormatException,
    );

    await store.close();
    await directory.delete(recursive: true);
  });

  test('lima favorit awal tetap masuk meski sudah ada favorit lain', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();
    await store.favorites.add(
      FavoriteMeal(id: 'nasi-goreng', name: 'Nasi goreng', calories: 450),
    );
    final day = DateTime(2026, 12, 12);
    final model = LogFoodViewModel(
      meals: store.meals,
      favorites: store.favorites,
      session: MealSession.breakfast,
      day: day,
    );
    await model.reload();

    expect(model.favorites.map((meal) => meal.name), [
      'Nasi goreng',
      'Nasi putih',
      'Telur rebus',
      'Pisang',
      'Tempe goreng',
      'Es teh manis',
    ]);
    expect(await store.meals.totalCaloriesOn(day), 0);

    await store.close();
    await directory.delete(recursive: true);
  });

  test('ketukan ganda pada favorit yang sama hanya mencatat sekali', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();
    final day = DateTime(2026, 12, 13, 20);
    final model = LogFoodViewModel(
      meals: store.meals,
      favorites: store.favorites,
      session: MealSession.dinner,
      day: day,
    );
    await model.reload();
    final favorite = model.favorites.first;
    await Future.wait([
      model.addFavorite(favorite),
      model.addFavorite(favorite),
    ]);

    expect(await store.meals.mealsOn(day), hasLength(1));
    expect(model.isFavoriteLogged(favorite), isTrue);

    await store.close();
    await directory.delete(recursive: true);
  });
}
