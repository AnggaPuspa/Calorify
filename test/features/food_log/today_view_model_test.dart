import 'dart:io';

import 'package:calorify/app/calorie_database.dart';
import 'package:calorify/features/food_log/food_log.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(sqfliteFfiInit);

  test('sisa kalori di Hari Ini dibaca dari SQLite', () async {
    final directory = await Directory.systemTemp.createTemp('calorify');
    final path = '${directory.path}${Platform.pathSeparator}calorify.db';
    final store = CalorieDatabase(path: path, factory: databaseFactoryFfi);
    await store.open();
    final today = DateTime(2026, 12, 11);
    await store.meals.add(
      MealEntry(
        id: 'pagi',
        name: 'Nasi goreng',
        calories: 450,
        eatenOn: today,
        session: MealSession.breakfast,
      ),
    );
    await store.meals.add(
      MealEntry(
        id: 'siang',
        name: 'Ayam',
        calories: 1050,
        eatenOn: today,
        session: MealSession.lunch,
      ),
    );

    final model = TodayViewModel(
      meals: store.meals,
      calorieTarget: 2007,
      day: today,
    );
    await model.reload();

    expect(model.eatenCalories, 1500);
    expect(model.remaining, 507);
    expect(model.remainingText, '507');
    expect(model.mealRows, hasLength(4));
    expect(model.mealRows.first.title, 'Sarapan');
    expect(model.mealRows.first.subtitle, 'Nasi goreng');
    expect(model.mealRows[1].title, 'Siang');
    expect(model.mealRows[1].subtitle, 'Ayam');
    expect(model.mealRows[2].calories, 0);
    expect(model.dateLabel, 'Jum, 11 Des');
    expect(model.mealRows.first.canDelete, isTrue);
    expect(model.mealRows[2].canDelete, isFalse);

    await model.removeSession(MealSession.breakfast);
    expect(model.eatenCalories, 1050);
    expect(model.mealRows.first.subtitle, isNull);
    await expectLater(
      model.removeSession(MealSession.snack),
      throwsFormatException,
    );

    await store.close();
    await directory.delete(recursive: true);
  });
}
