import 'dart:io';

import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/calorie_target/calorie_target.dart';
import 'package:calorify/features/favorite_food/favorite_food.dart';
import 'package:calorify/features/food_log/food_log.dart';
import 'package:calorify/features/profile/profile.dart';
import 'package:calorify/features/weight_history/weight_history.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(sqfliteFfiInit);

  test('data tetap ada setelah database ditutup dan dibuka lagi', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final today = DateTime(2026, 12, 12);
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);

    await store.open();
    await store.profiles.save(_male());
    await store.meals.add(
      MealEntry(
        id: 'pagi',
        name: 'Nasi',
        calories: 1000,
        eatenOn: today,
        session: MealSession.breakfast,
      ),
    );
    await store.meals.add(
      MealEntry(
        id: 'siang',
        name: 'Ayam',
        calories: 500,
        eatenOn: today,
        session: MealSession.lunch,
      ),
    );
    await store.meals.add(
      MealEntry(
        id: 'besok',
        name: 'Mie',
        calories: 900,
        eatenOn: DateTime(2026, 12, 13),
        session: MealSession.dinner,
      ),
    );
    await store.weights.add(
      WeightEntry(day: DateTime(2026, 12, 1), kilograms: 66),
    );
    await store.weights.add(WeightEntry(day: today, kilograms: 65));
    await store.favorites.add(
      FavoriteMeal(id: 'nasi', name: 'Nasi goreng', calories: 350),
    );
    await store.close();

    final reopened = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await reopened.open();
    final profile = await reopened.profiles.read();
    final target = CalorieTargetCalculator().calculate(profile!).calorieTarget;

    expect(profile.weightKg, 65);
    expect(target, 2007);
    expect(await reopened.meals.remainingOn(today, target), 507);
    expect(await reopened.meals.mealsOn(today), hasLength(2));
    expect((await reopened.weights.latest())?.kilograms, 65);
    expect((await reopened.weights.entries()).map((entry) => entry.kilograms), [
      66,
      65,
    ]);
    expect((await reopened.favorites.findById('nasi'))?.calories, 350);

    await reopened.close();
    await directory.delete(recursive: true);
  });

  test('id makanan ganda dan favorit yang tidak ada ditolak', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    final today = DateTime(2026, 12, 12);

    await store.open();
    await store.meals.add(
      MealEntry(
        id: 'nasi',
        name: 'Nasi',
        calories: 100,
        eatenOn: today,
        session: MealSession.lunch,
      ),
    );
    await store.favorites.add(
      FavoriteMeal(id: 'ayam', name: 'Ayam', calories: 200),
    );

    await expectLater(
      store.meals.add(
        MealEntry(
          id: 'nasi',
          name: 'Nasi lagi',
          calories: 50,
          eatenOn: today,
          session: MealSession.lunch,
        ),
      ),
      throwsFormatException,
    );
    await expectLater(
      store.favorites.remove('tidak-ada'),
      throwsFormatException,
    );
    await expectLater(store.meals.remove('tidak-ada'), throwsFormatException);
    await store.meals.removeOnDay(today, MealSession.lunch);
    expect(await store.meals.mealsOn(today), isEmpty);

    await store.close();
    await directory.delete(recursive: true);
  });

  test('hapus data mengosongkan profil, makanan, berat, dan favorit', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final today = DateTime(2026, 12, 12);
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();
    await store.profiles.save(_male());
    await store.meals.add(
      MealEntry(
        id: 'pagi',
        name: 'Nasi',
        calories: 200,
        eatenOn: today,
        session: MealSession.breakfast,
      ),
    );
    await store.weights.add(WeightEntry(day: today, kilograms: 65));
    await store.favorites.add(
      FavoriteMeal(id: 'nasi', name: 'Nasi', calories: 200),
    );

    await store.clear();

    expect(await store.profiles.read(), isNull);
    expect(await store.meals.mealsOn(today), isEmpty);
    expect(await store.weights.entries(), isEmpty);
    expect(await store.favorites.meals(), isEmpty);

    await store.close();
    await directory.delete(recursive: true);
  });

  test('database yang belum dibuka tidak bisa dibaca', () {
    final store = CalorieDatabase(
      path: 'unused.db',
      factory: databaseFactoryFfi,
    );

    expect(() => store.profiles, throwsStateError);
  });
}

BodyProfile _male() {
  return BodyProfile(
    sex: Sex.male,
    ageYears: 20,
    heightCm: 170,
    weightKg: 65,
    activityLevel: ActivityLevel.moderate,
    goal: CalorieGoal.loseWeight,
  );
}
